import { RandomStudyPage } from './RandomStudy';
import { BasicStudy } from './BasicStudy';
import { strFromRes } from '../utils/StrUtil';
import { SymbolGlyphModifier, TextModifier } from '@kit.ArkUI';
import { mediaquery } from '@kit.ArkUI'
import { StatementPage } from './Statement';


@Entry
@Component
struct Index {
  @Provide('navPathStack')
  navPathStack: NavPathStack = new NavPathStack();

  @Provide('titleModifier')
  titleModifier: TextModifier =
    new TextModifier()
      .fontFamily('WenXinXiLe')
      .fontColor($r('app.color.app_font_color'))
      .fontSize(30)

  @Provide('symbolModifier')
  symbolModifier: SymbolGlyphModifier =
    new SymbolGlyphModifier($r('sys.symbol.chevron_left'))
      .fontColor([$r('app.color.app_font_color')])
      .fontSize(30);

  @Provide('isLandscape')
  isLandscape: boolean = false;

  @Provide('statementIsClicked')
  statementIsClicked: boolean = false;

  private pages: Array<string> = [];
  private context?: Context = undefined;

  private listener: mediaquery.MediaQueryListener =
    this.getUIContext().getMediaQuery().matchMediaSync('(orientation: landscape)');

  onDirectionChange(mediaQueryResult: mediaquery.MediaQueryResult) {
    if (mediaQueryResult.matches) {
      this.isLandscape = true;
    } else {
      this.isLandscape = false;
    }
  }

  aboutToAppear(): void {
    this.context = this.getUIContext().getHostContext();

    let func = (mediaQueryResult: mediaquery.MediaQueryResult): void => this.onDirectionChange(mediaQueryResult);
    this.listener.on('change', func);

    this.pages.push(strFromRes($r('app.string.RandomStudyTitle'), this.context))
    this.pages.push(strFromRes($r('app.string.BasicStudyTitle'), this.context))
  }

  aboutToDisappear(): void {
    this.listener.off('change');
    this.isLandscape = false;
  }

  @Builder
  pageMap(name: string) {
    if (name === strFromRes($r('app.string.RandomStudyTitle'), this.context)) {
      RandomStudyPage();
    } else if (name === strFromRes($r('app.string.BasicStudyTitle'), this.context)) {
      BasicStudy();
    } else if (name === strFromRes($r('app.string.StatementPageTitle'), this.context)) {
      StatementPage();
    }
  }

  build() {
    Navigation(this.navPathStack) {
      Column() {
          List({ space: 12 }) {
            ForEach(this.pages, (item: string) => {
              ListItem() {
                Button(item)
                  .fontColor($r('app.color.app_font_color'))
                  .fontFamily('WenXinXiLe')
                  .fontSize(36)
                  .width('100%')
                  .height(72)
                  .backgroundColor($r('app.color.btn_bg'))
                  .onClick(() => {
                    this.navPathStack.pushPath({ name: item });
                  })
              }
            })
          }
          .width('90%')
          .layoutWeight(1)  // 让List占据剩余空间

          Text($r('app.string.StatementPageTitle'))
            .fontFamily('WenXinXiLe')
            .fontColor(Color.Blue)
            .width('90%')
            .textAlign(TextAlign.Center)
            .margin({ bottom: 20 })
            .onClick(() => {
              if (!this.statementIsClicked) {
                console.info("text clicked");
                this.navPathStack.pushPath({ name: strFromRes($r('app.string.StatementPageTitle'), this.context)})
              }
              this.statementIsClicked = true;
            })
      }
    }
    .title($r('app.string.mainTitle'),
      {
        mainTitleModifier: this.titleModifier
      }
    )
    .backgroundColor($r('app.color.app_bg'))
    .mode(NavigationMode.Auto)
    .navDestination(this.pageMap)
  }
}