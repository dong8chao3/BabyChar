import { MaokenText } from '../components/MaokenText';
import { RandomStudyPage } from './RandomStudy';
import { BasicStudy } from './BasicStudy';


@Entry
@Component
struct Index {
  @Provide('navPathStack') navPathStack: NavPathStack = new NavPathStack();
  private pages: string[] = ["RandomStudy", "SequenceStudy"];

  @Builder
  pageMap(name: string) {
    if (name === 'RandomStudy') {
      RandomStudyPage();
    } else if (name === 'SequenceStudy') {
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
              Text(item)
                .width('100%')
                .height(72)
                .backgroundColor('#FFFFFF')
                .borderRadius(24)
                .fontSize(16)
                .fontWeight(500)
                .textAlign(TextAlign.Center)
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
  }
}