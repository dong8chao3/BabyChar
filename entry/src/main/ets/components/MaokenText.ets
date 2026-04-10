@Component
export struct MaokenText {
  content: string | Resource = '';
  @State displayText: string = '';
  fontSize?: number | string;
  fontColor?: ResourceColor;

  aboutToAppear(): void {
    this.resolveContent();
  }

  private resolveContent(): void {
    if (typeof this.content === 'string') {
      this.displayText = this.content;
    } else {
      try {
        const context = this.getUIContext().getHostContext();
        if (context) {
          this.displayText = context.resourceManager.getStringSync(this.content.id);
        }
      } catch (error) {
        console.error('资源转换失败: ' + JSON.stringify(error));
        this.displayText = '';
      }
    }
  }

  build() {
    Text(this.displayText)
      .fontFamily('MaokenAssortedSans')
      .fontSize(this.fontSize ?? 28)
      .fontColor(this.fontColor ?? $r('app.color.maoken_font_color'))
  }
}