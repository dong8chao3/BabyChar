import { CharGroupSelect } from '../components/CharGroupSelect'
import AudioManager from '../services/AudioManager'
import { TextModifier } from '@kit.ArkUI';
import { strFromRes } from '../utils/StrUtil';
import { common } from '@kit.AbilityKit'
import { curves } from '@kit.ArkUI';  // 导入 curves 模块


@Component
export struct RandomStudyPage {
  @Consume('navPathStack')
  navPathStack: NavPathStack;

  @Consume('titleModifier')
  titleModifier: TextModifier;

  @Consume('symbolModifier')
  private symbolModifier: SymbolGlyphModifier;

  @Consume('isLandscape')
  isLandscape: boolean;

  context = this.getUIContext().getHostContext();

  @State chars: string = '';
  @State index: number = 0;
  @State selectedLetterGroup: string = strFromRes($r('app.string.PinyinInitial'), this.context);
  private audioManager = AudioManager;

  // 动画相关状态
  @State isPlaying: boolean = false;
  @State textScale: number = 1.0;
  @State textTranslateY: number = 0;
  @State textColor: ResourceColor = $r('app.color.maoken_font_color');
  @State textOpacity: number = 1.0;
  @State textRotation: number = 0;

  private timeoutIds: number[] = [];

  // 创建弹簧曲线 - 模拟过冲回弹效果[citation:2]
  // springMotion 参数: response(响应速度), dampingFraction(阻尼系数), overlapDuration(重叠时长)
  // 阻尼系数 < 1 会产生过冲回弹效果，类似 OvershootInterpolator
  private springCurve: curves.ICurve = curves.springMotion(0.4, 0.6, 0);

  private updateChar(): void {
    if (this.index === 0) {
      this.chars = AudioManager.audioFiles.randomShengMu();
    } else if (this.index === 1) {
      this.chars = AudioManager.audioFiles.randomYunMu();
    } else if (this.index === 2) {
      this.chars = AudioManager.audioFiles.randomLower();
    } else if (this.index === 3) {
      this.chars = AudioManager.audioFiles.randomUpper();
    } else {
      this.chars = '';
    }
  }

  async aboutToAppear() {
    try {
      let context = this.getUIContext().getHostContext();
      await this.audioManager.init(context);
      this.chars = this.audioManager.audioFiles.randomShengMu();
    } catch (err) {
      console.error('Failed to init audio', err);
    }
  }

  aboutToDisappear() {
    this.timeoutIds.forEach(id => clearTimeout(id));
    this.timeoutIds = [];
    this.audioManager.release();
  }

  private playWithAnimation(audioPath: string) {
    if (this.isPlaying) {
      return;
    }

    this.isPlaying = true;

    // 第一阶段：弹起（放大、上移、变色）
    this.textScale = 1.5;
    this.textTranslateY = -30;
    this.textColor = Color.Orange;
    this.textOpacity = 0.8;
    this.textRotation = 10;

    // 第二阶段：回弹复位（使用弹簧曲线自动产生弹性效果）
    const timeoutId1 = setTimeout(() => {
      if (this.isPlaying) {
        this.textScale = 1.0;
        this.textTranslateY = 0;
        this.textColor = $r('app.color.maoken_font_color');
        this.textOpacity = 1.0;
        this.textRotation = 0;
      }
    }, 150);
    this.timeoutIds.push(timeoutId1);

    // 动画结束
    const timeoutId2 = setTimeout(() => {
      this.isPlaying = false;
    }, 600);
    this.timeoutIds.push(timeoutId2);

    this.audioManager.play(audioPath);
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Column() {
            CharGroupSelect({
              selectedValue: this.selectedLetterGroup,
              onSelectChange: (index: number, text?: string | undefined) => {
                console.info('Select:' + index);
                this.index = index;
                if (text) {
                  this.selectedLetterGroup = text;
                }
                this.updateChar();
              }
            });
          }
          .width('80%')
        }
        .height('20%')
        .width('100%')
        .justifyContent(FlexAlign.Center)

        Row() {
          Column() {
            // 带动画的 Text 组件 - 使用 springMotion 曲线
            Text(this.chars)
              .id('CharText')
              .fontSize($r('app.float.page_text_font_size'))
              .fontFamily('MaokenAssortedSans')
              .fontColor(this.textColor)
              .scale({ x: this.textScale, y: this.textScale })
              .translate({ y: this.textTranslateY })
              .opacity(this.textOpacity)
              .rotate({ angle: this.textRotation })
              // 使用 springMotion 物理曲线，产生自然的弹性效果[citation:2]
              // 注意：使用物理曲线时，duration 参数不生效，动画时长由曲线参数决定
              .animation({
                curve: this.springCurve,
                iterations: 1,
                playMode: PlayMode.Normal
              })

            Button($r('app.string.Play'))
              .fontFamily('MaokenAssortedSans')
              .fontColor($r('app.color.maoken_font_color'))
              .fontSize(30)
              .type(ButtonType.Capsule)
              .margin({ top: 20 })
              .backgroundColor($r('app.color.btn_bg'))
              .width('40%')
              .height(this.isLandscape ? '20%' : '10%')
              .enabled(!this.isPlaying)
              .onClick(() => {
                let audioPath: string;
                if (this.index === 2) {
                  audioPath = 'letters/' + this.chars.toString().toUpperCase();
                } else if (this.index === 3) {
                  audioPath = 'letters/' + this.chars.toString();
                } else {
                  audioPath = this.chars.toString();
                }
                this.playWithAnimation(audioPath);
              })

            Button($r('app.string.Change'))
              .fontFamily('MaokenAssortedSans')
              .fontColor($r('app.color.maoken_font_color'))
              .fontSize(30)
              .type(ButtonType.Capsule)
              .margin({ top: 20 })
              .backgroundColor($r('app.color.btn_bg'))
              .width('40%')
              .height(this.isLandscape ? '20%' : '10%')
              .enabled(!this.isPlaying)
              .onClick(() => {
                this.updateChar();
              })
          }
          .width('100%')
          .alignItems(HorizontalAlign.Center)
        }
        .height('80%')
      }
      .width('100%')
      .height('100%')
    }
    .title($r('app.string.RandomStudyTitle'),
      {
        mainTitleModifier: this.titleModifier
      }
    )
    .backgroundColor($r('app.color.app_bg'))
    .backButtonIcon(this.symbolModifier)
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}