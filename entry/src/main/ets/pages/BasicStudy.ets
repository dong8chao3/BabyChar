import { CharGroupSelect } from '../components/CharGroupSelect';
import AudioManager from '../services/AudioManager'
import { TextModifier } from '@kit.ArkUI';
import { strFromRes } from '../utils/StrUtil';

@Component
export struct BasicStudy {
  @Consume('navPathStack')
  navPathStack: NavPathStack;

  @Consume('titleModifier')
  titleModifier: TextModifier;

  @Consume('symbolModifier')
  private symbolModifier: SymbolGlyphModifier;

  @Consume('isLandscape')
  isLandscape: boolean;

  context = this.getUIContext().getHostContext();
  @State index: number = 0;
  @State selectedLetterGroup: string = strFromRes($r('app.string.PinyinInitial'), this.context);
  @State charGroup: string[] = AudioManager.audioFiles.shengMu;
  private audioManager = AudioManager;

  // 使用@Watch监听index变化
  @State @Watch('onIndexChange') currentIndex: number = 0;

  // 存储每个按钮的播放状态和动画缩放值
  @State playingStates: Map<string, boolean> = new Map();
  @State animationScales: Map<string, number> = new Map();
  private animationTimers: Map<string, number> = new Map();

  async aboutToAppear() {
    try {
      // 获取上下文并初始化 SoundPool
      let context = this.getUIContext().getHostContext();
      await this.audioManager.init(context);
      this.updateCharGroup();

      // 注册音频播放完成的回调
      this.audioManager.setOnPlayFinishCallback(() => {
        // 当音频播放完成时，停止所有动画
        this.stopAllAnimations();
      });
    } catch (err) {
      console.error('Failed to init audio', err);
    }
  };

  aboutToDisappear() {
    this.stopAllAnimations();
    this.audioManager.release();
  }

  private updateCharGroup(): void {
    if (this.index === 0) {
      this.charGroup = [...AudioManager.audioFiles.shengMu];
    } else if (this.index === 1) {
      this.charGroup = [...AudioManager.audioFiles.yunMu];
    } else if (this.index === 2) {
      this.charGroup = [...AudioManager.audioFiles.lower];
    } else if (this.index === 3) {
      this.charGroup = [...AudioManager.audioFiles.upper];
    } else {
      this.charGroup = [];
    }

    // 初始化新按钮的状态
    this.charGroup.forEach(letter => {
      if (!this.playingStates.has(letter)) {
        this.playingStates.set(letter, false);
        this.animationScales.set(letter, 1.0);
      }
    });
  }

  private onIndexChange(): void {
    this.updateCharGroup();
  };

  /**
   * 播放音频并显示动画
   * @param letter 字母标识
   * @param audioPath 音频路径
   */
  private playWithAnimation(letter: string, audioPath: string) {
    // 如果当前正在播放，先停止之前的动画
    if (this.playingStates.get(letter)) {
      return; // 防止重复点击
    }

    // 开始播放动画
    this.startAnimation(letter);

    try {
      // 播放音频
      this.audioManager.play(audioPath);

      // 注意：音频播放完成后，会在 AudioManager 的回调中停止动画
      // 这里设置一个超时保护，防止回调未触发
      setTimeout(() => {
        if (this.playingStates.get(letter)) {
          this.stopAnimation(letter);
        }
      }, 3000); // 3秒后强制停止动画

    } catch (error) {
      console.error(`播放失败 ${letter}:`, error);
      this.stopAnimation(letter);
    }
  }

  /**
   * 开始按钮的动画效果
   * @param letter 字母标识
   */
  private startAnimation(letter: string) {
    // 停止该按钮之前的动画
    this.stopAnimation(letter);

    // 设置播放状态为 true
    this.playingStates.set(letter, true);

    // 创建动画计时器，实现脉冲缩放效果
    let startTime = Date.now();
    const timer = setInterval(() => {
      if (!this.playingStates.get(letter)) {
        // 如果已经停止播放，清除计时器
        if (this.animationTimers.has(letter)) {
          clearInterval(this.animationTimers.get(letter)!);
          this.animationTimers.delete(letter);
        }
        return;
      }

      // 使用正弦波实现平滑的缩放动画（1.0 -> 1.3 -> 1.0）
      const elapsed = (Date.now() - startTime) / 200; // 控制动画速度
      const scale = 1.0 + Math.sin(elapsed) * 0.3;
      this.animationScales.set(letter, scale);

      // 强制刷新UI
      this.animationScales = new Map(this.animationScales);
    }, 50); // 每50ms更新一次

    this.animationTimers.set(letter, timer);
  }

  /**
   * 停止指定按钮的动画
   * @param letter 字母标识
   */
  private stopAnimation(letter: string) {
    // 清除计时器
    if (this.animationTimers.has(letter)) {
      clearInterval(this.animationTimers.get(letter)!);
      this.animationTimers.delete(letter);
    }

    // 重置状态
    this.playingStates.set(letter, false);
    this.animationScales.set(letter, 1.0);

    // 强制刷新UI
    this.animationScales = new Map(this.animationScales);
  }

  /**
   * 停止所有按钮的动画
   */
  private stopAllAnimations() {
    this.playingStates.forEach((_, letter) => {
      this.stopAnimation(letter);
    });
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column, justifyContent: FlexAlign.Center }) {
        CharGroupSelect({
          selectedValue: this.selectedLetterGroup,
          onSelectChange: (index: number, text?: string | undefined) => {
            console.info('Select:' + index);
            this.index = index;
            this.currentIndex = index;
            if (text) {
              this.selectedLetterGroup = text;
            }
            this.updateCharGroup()
          }
        }).width('80%')

        Grid() {
          ForEach(this.charGroup, (initial: string, index: number) => {
            GridItem() {
              // 使用 Stack 布局实现按钮和动画效果的叠加
              Stack() {
                Button(initial)
                  .fontFamily('MaokenAssortedSans')
                  .fontColor($r('app.color.maoken_font_color'))
                  .fontSize(20)
                  .backgroundColor($r('app.color.btn_bg'))
                  .width('100%')
                  .height(30)
                  .scale({
                    x: this.animationScales.get(initial) || 1.0,
                    y: this.animationScales.get(initial) || 1.0
                  })
                  .animation({
                    duration: 100,
                    curve: Curve.EaseInOut
                  })

                // 播放时的波纹效果（可选）
                if (this.playingStates.get(initial)) {
                  Circle()
                    .width(40)
                    .height(40)
                    .fillOpacity(0)
                    .strokeWidth(2)
                    .stroke(Color.Orange)
                    .scale({
                      x: (this.animationScales.get(initial) || 1.0) * 1.5,
                      y: (this.animationScales.get(initial) || 1.0) * 1.5
                    })
                    .opacity(1 - ((this.animationScales.get(initial) || 1.0) - 1) / 0.3)
                }
              }
              .width('100%')
              .height(34)
              .alignContent(Alignment.Center)
            }
            .padding(2)
            .onClick(() => {
              // 构建音频路径并播放
              let audioPath: string;
              if (this.index === 2) {
                audioPath = 'letters/' + initial.toUpperCase();
              } else if (this.index === 3) {
                audioPath = 'letters/' + initial;
              } else {
                audioPath = initial;
              }

              // 播放音频并显示动画
              this.playWithAnimation(initial, audioPath);
            })
          }, (initial: string, index: number) => initial + index.toString())
        }
        .columnsTemplate(this.isLandscape ? '1fr 1fr 1fr 1fr 1fr' : '1fr 1fr 1fr')
        .rowsGap(4)
        .columnsGap(2)
        .padding(2)
        .width('100%')
        .layoutWeight(1)
      }
    }
    .title($r('app.string.BasicStudyTitle'),
      {
        mainTitleModifier: this.titleModifier
      }
    )
    .backButtonIcon(this.symbolModifier)
    .backgroundColor($r('app.color.app_bg'))
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}