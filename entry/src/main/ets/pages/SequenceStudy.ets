@Component
export struct SequenceStudy {
  @Consume('navPathStack') navPathStack:NavPathStack;
  context = this.getUIContext().getHostContext();

  build() {
    NavDestination() {
      Column() {
        Text('SequenceStudy')
      }
      .width('100%')
      .height('100%')
    }
    .title('SequenceStudy')
    .onBackPressed(() => {
      const popDestinationInfo = this.navPathStack.pop();
      console.info(JSON.stringify(popDestinationInfo));
      return true;
    })
  }
}