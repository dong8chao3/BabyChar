import { CharGroupSelect } from '../components/CharGroupSelect'
import  AudioManager  from '../services/AudioManager'
import { TextModifier } from '@kit.ArkUI';
import { MaokenText } from '../components/MaokenText';
import { strFromRes } from '../utils/StrUtil';
import { window } from '@kit.ArkUI'
import { common } from '@kit.AbilityKit'


@Component
export struct RandomStudyPage {
  @Consume('navPathStack')
  navPathStack: NavPathStack;

  @Consume('titleModifier')
  titleModifier: TextModifier;

  @Consume('symbolModifier')
  private symbolModifier: SymbolGlyphModifier;

  context = this.getUIContext().getHostContext();

  @State chars: string = '';
  @State index: number = 0;
  @State selectedLetterGroup: string = strFromRes($r('app.string.PinyinInitial'), this.context);
  private audioManager = AudioManager;
  @State isLandscape: boolean = false;
  private aContext = this.context as common.UIAbilityContext;
  private windowObj =  this.aContext.windowStage.getMainWindowSync();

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
      const rect = this.windowObj.getWindowProperties().windowRect;
      this.isLandscape = rect.width > rect.height;

      this.windowObj.on('windowSizeChange', (size: window.Size) => {
        this.isLandscape = size.width > size.height;
        console.debug("window size changed, isLandscape is %s", this.isLandscape);
      })

      // 获取上下文并初始化 SoundPool
      let context = this.getUIContext().getHostContext();
      await this.audioManager.init(context);
      this.chars = this.audioManager.audioFiles.randomShengMu();
    } catch (err) {
      console.error('Failed to init audio', err);
    }
  }

  aboutToDisappear() {
    this.windowObj.off('windowSizeChange');
    this.audioManager.release();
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
            Text(this.chars)
              .id('CharText')
              .fontSize($r('app.float.page_text_font_size'))
              .fontFamily('MaokenAssortedSans')
              .fontColor($r('app.color.maoken_font_color'))

            Button($r('app.string.Play'))
              .fontFamily('MaokenAssortedSans')
              .fontColor($r('app.color.maoken_font_color'))
              .fontSize(30)
              .type(ButtonType.Capsule)
              .margin({
                top: 20
              })
              .backgroundColor($r('app.color.btn_bg'))
              .width('40%')
              .height(this.isLandscape ? '20%' : '10%')
              .onClick(() => {
                if (this.index === 2) {
                  this.audioManager.play('letters/' + this.chars.toString().toUpperCase());
                } else if (this.index === 3){
                  this.audioManager.play('letters/' + this.chars.toString());
                } else {
                  this.audioManager.play(this.chars.toString());
                }
              })

            Button($r('app.string.Change'))
              .fontFamily('MaokenAssortedSans')
              .fontColor($r('app.color.maoken_font_color'))
              .fontSize(30)
              .type(ButtonType.Capsule)
              .margin({
                top: 20
              })
              .backgroundColor($r('app.color.btn_bg'))
              .width('40%')
              .height(this.isLandscape ? '20%' : '10%')
              .onClick(() => {
                this.updateChar();
              })
          }
          .width('100%')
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