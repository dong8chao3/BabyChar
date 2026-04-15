import { CharGroupSelect } from '../components/CharGroupSelect';
import { MaokenText } from '../components/MaokenText'
import  AudioManager  from '../services/AudioManager'
import { TextModifier } from '@kit.ArkUI';

@Component
export struct BasicStudy {
  @Consume('navPathStack')
  navPathStack:NavPathStack;

  @Consume('titleModifier')
  titleModifier: TextModifier;

  @Consume('symbolModifier')
  private symbolModifier: SymbolGlyphModifier;

  @Consume('isLandscape')
  isLandscape: boolean;

  context = this.getUIContext().getHostContext();
  @State index: number = 0;
  @State selectedLetterGroup: string = '拼音声母';
  @State charGroup: string[] = AudioManager.audioFiles.shengMu;
  private audioManager = AudioManager;

  // 使用@Watch监听index变化
  @State @Watch('onIndexChange') currentIndex: number = 0;


  async aboutToAppear() {
    try {
      // 获取上下文并初始化 SoundPool
      let context = this.getUIContext().getHostContext();
      await this.audioManager.init(context);
      this.updateCharGroup();
    } catch (err) {
      console.error('Failed to init audio', err);
    }
  };

  aboutToDisappear() {
    this.audioManager.release();
  }

  @Builder
  customTitle() {
    MaokenText({
      content: $r('app.string.BasicStudyTitle'),
      fontSize: 36
    })
  }

  private updateCharGroup(): void {
    if (this.index === 0) {
      this.charGroup = [...AudioManager.audioFiles.shengMu];
    } else if (this.index === 1) {
      this.charGroup= [...AudioManager.audioFiles.yunMu];
    } else if (this.index === 2) {
      this.charGroup= [...AudioManager.audioFiles.lower];
    } else if (this.index === 3) {
      this.charGroup= [...AudioManager.audioFiles.upper];
    } else {
      this.charGroup = [];
    }
  }

  private onIndexChange(): void {
    this.updateCharGroup();
  };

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
              Button(initial)
                .fontFamily('MaokenAssortedSans')
                .fontColor($r('app.color.maoken_font_color'))
                .fontSize(20)
                .backgroundColor($r('app.color.btn_bg'))
                .width('100%')
                .height(30)
            }
            .padding(2)
            .onClick(() => {
              if (this.index === 2) {
                this.audioManager.play('letters/' + initial.toUpperCase());
              } else if (this.index === 3) {
                this.audioManager.play('letters/' + initial);
              } else {
                this.audioManager.play(initial);
              }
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