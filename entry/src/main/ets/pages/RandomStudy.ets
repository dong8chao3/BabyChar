import { MaokenText } from "../components/MaokenText";

@Component
export struct RandomStudyPage {
  @Consume('navPathStack') navPathStack: NavPathStack;
  context = this.getUIContext().getHostContext();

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
    .title('RandomStudy')
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}