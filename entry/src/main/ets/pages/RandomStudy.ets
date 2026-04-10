import { MaokenText } from "../components/MaokenText";

@Component
export struct RandomStudyPage {
  @Consume('navPathStack') navPathStack: NavPathStack;
  context = this.getUIContext().getHostContext();

  @Builder
  customTitle() {
    MaokenText({
      content: $r('app.string.RandomStudyTitle'),
      fontColor: '#FFB6B6',
      fontSize: 36
    })
  }

  build() {
    NavDestination() {
      Column() {
        MaokenText( {
          content: 'RandomStudy',
        } )
      }
      .width('100%')
      .height('100%')
    }
    .title(this.customTitle())
    .backgroundColor('#e6f7ff')
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}