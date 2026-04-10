import { MaokenText } from '../components/MaokenText'
import  AudioManager  from '../services/AudioManager'

@Component
export struct RandomStudyPage {
  @Consume('navPathStack') navPathStack: NavPathStack;
  context = this.getUIContext().getHostContext();
  @State chars: string = '';
  @State index: number = 0;
  @State selectedLetterGroup: string = '拼音声母';
  private audioManager = AudioManager;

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
      // 获取上下文并初始化 SoundPool
      let context = this.getUIContext().getHostContext();
      await this.audioManager.init(context);
      this.chars = this.audioManager.audioFiles.randomShengMu();
    } catch (err) {
      console.error('Failed to init audio', err);
    }
  }

  aboutToDisappear() {
    // 页面销毁时清理资源
    this.audioManager.release();
  }

  @Builder
  customTitle() {
    MaokenText({
      content: $r('app.string.RandomStudyTitle'),
      fontSize: 36
    })
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Column() {
            Select([
              {value: '拼音声母'},
              {value: '拼音韵母'},
              {value: '小写英文字母'},
              {value: '大写英文字母'},])
              .value(this.selectedLetterGroup)
              .selected(0)
              .fontColor($r('app.color.maoken_font_color'))
              .font({ family: 'MaokenAssortedSans', size: 16 })
              .optionFontColor($r('app.color.maoken_font_color'))
              .optionFont({ family: 'MaokenAssortedSans', size: 16 })
              .selectedOptionBgColor($r('app.color.btn_bg'))
              .selectedOptionFont({ family: 'MaokenAssortedSans', size: 16 })
              .selectedOptionFontColor($r('app.color.maoken_font_color'))
              .divider(null)
              .width('100%')
              .onSelect((index: number, text?: string | undefined) => {
                console.info('Select:' + index);
                this.index = index;
                if (text) {
                  this.selectedLetterGroup = text;
                }
                this.updateChar();
              })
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

            Button() {
              MaokenText({
                content: '播放',
              })
            }
            .type(ButtonType.Capsule)
            .margin({
              top: 20
            })
            .backgroundColor($r('app.color.btn_bg'))
            .width('40%')
            .height('10%')
            .onClick(() => {
              if (this.index === 2) {
                this.audioManager.play('letters/' + this.chars.toString().toUpperCase());
              } else if (this.index === 3){
                this.audioManager.play('letters/' + this.chars.toString());
              } else {
                this.audioManager.play(this.chars.toString());
              }
            })

            Button() {
              MaokenText({
                content: '换'
              })
            }
            .type(ButtonType.Capsule)
            .margin({
              top: 20
            })
            .backgroundColor($r('app.color.btn_bg'))
            .width('40%')
            .height('10%')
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
    .title(this.customTitle())
    .backgroundColor($r('app.color.app_bg'))
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}