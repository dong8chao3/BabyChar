import { SymbolGlyphModifier } from '@kit.ArkUI';
import { strFromRes } from '../utils/StrUtil';

interface SelectOption {
  value: string;
};

@Component
export struct CharGroupSelect {
  context = this.getUIContext().getHostContext();
  // 当前选中的值
  @Prop selectedValue: string = strFromRes($r('app.string.PinyinInitial'), this.context);

  // 外部传入的选中回调
  onSelectChange?: (index: number, text: string) => void;

  private symbolModifier: SymbolGlyphModifier =
    new SymbolGlyphModifier($r('sys.symbol.chevron_down'))
    .fontColor([$r('app.color.maoken_font_color')]);

  // 使用接口类型
  private selectOptions: SelectOption[] = [
    { value: strFromRes($r('app.string.PinyinInitial'), this.context)},
    { value: strFromRes($r('app.string.PinyinFinal'), this.context)},
    { value: strFromRes($r('app.string.Lowercase'), this.context)},
    { value: strFromRes($r('app.string.Uppercase'), this.context)}
  ];

  build() {
    Select(this.selectOptions)
      .value(this.selectedValue)
      .selected(0)
      .fontColor($r('app.color.maoken_font_color'))
      .font({ family: 'MaokenAssortedSans', size: 16 })
      .optionFontColor($r('app.color.maoken_font_color'))
      .optionFont({ family: 'MaokenAssortedSans', size: 16 })
      .selectedOptionBgColor($r('app.color.btn_bg'))
      .selectedOptionFont({ family: 'MaokenAssortedSans', size: 16 })
      .selectedOptionFontColor($r('app.color.maoken_font_color'))
      .arrowModifier(this.symbolModifier)
      .divider(null)
      .width('100%')
      .onSelect((index: number, text?: string | undefined) => {
        if (text && this.onSelectChange) {
          this.onSelectChange(index, text);
        };
      });
  };
};
