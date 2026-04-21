import { SymbolGlyphModifier } from '@kit.ArkUI';
import { strFromRes } from '../utils/StrUtil';

interface SelectOption {
  value: string;
};

@Component
export struct CharGroupSelect {
  context = this.getUIContext().getHostContext();
  // 当前选中的值
  @Link selectedValue: string;
  @State private selectedIndex: number = 0;

  // 外部传入的选中回调
  onSelectChange?: (index: number, text: string) => void;

  private symbolModifier: SymbolGlyphModifier =
    new SymbolGlyphModifier($r('sys.symbol.chevron_down'))
    .fontColor([$r('app.color.app_font_color')]);

  // 使用接口类型
  private selectOptions: SelectOption[] = [
    { value: strFromRes($r('app.string.PinyinInitial'), this.context)},
    { value: strFromRes($r('app.string.PinyinFinal'), this.context)},
    { value: strFromRes($r('app.string.Lowercase'), this.context)},
    { value: strFromRes($r('app.string.Uppercase'), this.context)}
  ];

  aboutToAppear(): void {
    this.updateIndexFromValue();
  }

  private updateIndexFromValue() {
    const index = this.selectOptions.findIndex(option => option.value === this.selectedValue);
    if (index !== -1 && this.selectedIndex !== index) {
      this.selectedIndex = index;
    } else if (index === -1 && this.selectedIndex !== 0) {
      this.selectedIndex = 0;
      this.selectedValue = this.selectOptions[0].value;
    }
  }

  build() {
    Select(this.selectOptions)
      .value(this.selectedValue)
      .selected(this.selectedIndex)
      .fontColor($r('app.color.app_font_color'))
      .font({ family: 'WenXinXiLe', size: 16 })
      .optionFontColor($r('app.color.app_font_color'))
      .optionFont({ family: 'WenXinXiLe', size: 16 })
      .selectedOptionBgColor($r('app.color.btn_bg'))
      .selectedOptionFont({ family: 'WenXinXiLe', size: 16 })
      .selectedOptionFontColor($r('app.color.app_font_color'))
      .arrowModifier(this.symbolModifier)
      .divider(null)
      .width('100%')
      .onSelect((index: number, text?: string | undefined) => {
        if (text && this.onSelectChange) {
          this.onSelectChange(index, text);
        };
        this.updateIndexFromValue();
      });
  };
};
