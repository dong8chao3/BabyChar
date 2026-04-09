import { MaokenText } from './MaokenText'

@Component
export struct CustomTitle {
  content: Resource = $r('app.string.none');  // 作为外部传入的参数
  fontColor: string = '#FFB6B6';  // 提供默认值
  fontSize: number = 36;

  build() {
    MaokenText({
      content: this.content,
      fontColor: this.fontColor,
      fontSize: this.fontSize
    })
  }
}