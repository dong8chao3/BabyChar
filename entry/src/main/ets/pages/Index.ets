import { MaokenText } from '../components/MaokenText';
import { RandomStudyPage } from './RandomStudy';
import { BasicStudy } from './BasicStudy';
import { strFromRes } from '../utils/StrUtil';


@Entry
@Component
struct Index {
  @Provide('navPathStack') navPathStack: NavPathStack = new NavPathStack();
  private pages: Array<string> = [];
  private context?: Context = undefined;

  aboutToAppear(): void {
    this.context = this.getUIContext().getHostContext();
    this.pages.push(strFromRes($r('app.string.RandomStudyTitle'), this.context))
    this.pages.push(strFromRes($r('app.string.BasicStudyTitle'), this.context))
  }

  @Builder
  pageMap(name: string) {
    if (name === strFromRes($r('app.string.RandomStudyTitle'), this.context)) {
      RandomStudyPage();
    } else if (name === strFromRes($r('app.string.BasicStudyTitle'), this.context)) {
      BasicStudy();
    }
  }

  @Builder
  customTitle() {
    MaokenText({
      content: $r('app.string.mainTitle'),
      fontColor: '#FFB6B6',
      fontSize: 36
    })
  }

  build() {
    Column() {
      Navigation(this.navPathStack) {
        List({ space: 12 }) {
          ForEach(this.pages, (item: string) => {
            ListItem() {
              Button() {
                MaokenText({
                  content: item
                })
              }
              .width('100%')
              .height(72)
              .backgroundColor('#ffd966')
              .onClick(() => {
                this.navPathStack.pushPath({ name: item });
              })
            }
          })
        }
        .width('90%')
        .margin({ top: 12 })
      }
      .title(this.customTitle())
      .mode(NavigationMode.Auto)
      .navDestination(this.pageMap)
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#e6f7ff')
  }
}