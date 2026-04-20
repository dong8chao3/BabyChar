@Component
export struct StatementPage {
  @Consume('navPathStack')
  navPathStack: NavPathStack;

  @Consume('symbolModifier')
  symbolModifier: SymbolGlyphModifier;

  @Consume('statementIsClicked')
  statementIsClicked: boolean;

  aboutToDisappear(): void {
    this.statementIsClicked = false;
  }

  build() {
    NavDestination() {
      Scroll() {
        Column() {
          // 标题
          Text('BabyChar 儿童隐私保护声明')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .width('100%')
            .textAlign(TextAlign.Center)
            .margin({ top: 16, bottom: 8 })

          // 更新日期
          Text('更新日期：2026年4月20日')
            .fontSize(14)
            .opacity(0.6)
            .width('100%')
            .textAlign(TextAlign.Center)
            .margin({ bottom: 20 })

          // 声明内容
          Column({ space: 16 }) {
            // 引言段落
            Text('BabyChar（以下简称“我们”）深知儿童（指未满十四周岁的未成年人）个人信息和隐私安全的重要性。我们致力于保护儿童隐私，并遵循《中华人民共和国个人信息保护法》《中华人民共和国未成年人保护法》《儿童个人信息网络保护规定》等法律法规。')
              .fontSize(16)
              .lineHeight(24)

            Text('本声明是我们《隐私政策》的组成部分，如《隐私政策》与本声明不一致的，以本声明为准。')
              .fontSize(16)
              .lineHeight(24)
              .fontWeight(FontWeight.Medium)

            Text('请儿童的父母或其他监护人（以下简称“您”）在您监护的儿童使用我们的服务前，仔细阅读并充分理解本声明的全部内容。如果您不同意本声明的内容，请要求您监护的儿童立即停止使用我们的服务。')
              .fontSize(16)
              .lineHeight(24)
              .fontWeight(FontWeight.Medium)

            // 一、监护人同意
            Text('一、监护人同意')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('如您是儿童监护人，请您仔细阅读本声明，并在同意后允许您监护的儿童使用我们的服务。如您是儿童，请务必通知您的监护人一起阅读本声明，并在获得监护人明确同意后再使用我们的服务。')
              .fontSize(16)
              .lineHeight(24)

            Text('我们将根据本声明采取严格措施保护儿童个人信息。当您监护的儿童使用我们的服务时，我们视为您已同意我们按照本声明保护您及您监护的儿童的个人信息。')
              .fontSize(16)
              .lineHeight(24)

            // 二、我们不收集儿童个人信息
            Text('二、我们不收集儿童个人信息')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('我们郑重承诺：BabyChar 完全不收集任何儿童个人信息。')
              .fontSize(16)
              .lineHeight(24)
              .fontWeight(FontWeight.Medium)

            Text('具体说明如下：')
              .fontSize(16)
              .lineHeight(24)

            Column({ space: 8 }) {
              Text('• 无需注册登录：BabyChar 无需注册账号或登录即可使用全部功能，我们不会收集儿童的昵称、年龄、手机号码、电子邮箱等任何身份信息。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 无信息收集功能：BabyChar 不要求儿童填写任何表单、不获取相册权限、不获取位置信息、不获取通讯录权限、不开启麦克风或摄像头。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 无信息发布功能：BabyChar 不支持评论、发帖、上传图片、语音输入等任何儿童主动发布信息的功能。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 无个性化推荐：BabyChar 不收集儿童的使用行为数据，不进行任何形式的个性化推荐或算法分析。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 不接入第三方SDK：BabyChar 不接入任何第三方统计分析、广告推送、社交分享等SDK，不存在任何第三方间接收集儿童信息的渠道。')
                .fontSize(15)
                .lineHeight(22)
            }
            .alignItems(HorizontalAlign.Start)
            .width('100%')

            Text('简而言之：儿童使用 BabyChar 的过程中，没有任何个人信息离开儿童的设备。')
              .fontSize(16)
              .lineHeight(24)
              .fontWeight(FontWeight.Bold)
              .backgroundColor('#F0F0F0')
              .padding(12)
              .borderRadius(8)
              .width('100%')

            // 三、我们如何保护儿童隐私
            Text('三、我们如何保护儿童隐私')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('虽然 BabyChar 不收集儿童个人信息，我们仍采取以下措施保护儿童隐私安全：')
              .fontSize(16)
              .lineHeight(24)

            Column({ space: 8 }) {
              Text('• 本地存储透明化：如应用需要在本地（儿童设备上）存储任何数据，我们将通过明显方式告知监护人，并由监护人控制是否允许。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 权限最小化：BabyChar 仅申请保障应用运行所必需的系统权限，不申请任何与核心功能无关的敏感权限。')
                .fontSize(15)
                .lineHeight(22)
              Text('• 无网络数据传输：BabyChar 不会将儿童设备上的任何数据传输至我们的服务器或任何第三方服务器。')
                .fontSize(15)
                .lineHeight(22)
            }
            .alignItems(HorizontalAlign.Start)
            .width('100%')

            // 四、监护人如何管理
            Text('四、监护人如何管理')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('由于 BabyChar 完全不收集儿童个人信息，因此不存在监护人需要查询、更正或删除服务器上儿童个人信息的情况。')
              .fontSize(16)
              .lineHeight(24)

            Text('如您对本声明有任何疑问，或发现应用存在任何疑似收集儿童信息的行为，请立即通过以下方式联系我们：')
              .fontSize(16)
              .lineHeight(24)

            Text('客服邮箱：dong8chao3@163.com')
              .fontSize(16)
              .fontColor('#007DFF')
              .lineHeight(24)
              .copyOption(CopyOptions.LocalDevice)  // 允许复制邮箱

            // 五、本声明的变更
            Text('五、本声明的变更')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('我们可能会适时更新本声明。如发生任何变更（包括从“不收集”变为“收集”这种重大变化），我们将通过应用更新说明显著提示，并重新获取您的同意。')
              .fontSize(16)
              .lineHeight(24)

            // 六、联系我们
            Text('六、联系我们')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })

            Text('如您对本声明有任何疑问、意见或建议，可以通过以下方式联系我们：')
              .fontSize(16)
              .lineHeight(24)

            Text('客服邮箱：dong8chao3@163.com')
              .fontSize(16)
              .fontColor('#007DFF')
              .lineHeight(24)
              .copyOption(CopyOptions.LocalDevice)

            Text('举报邮箱：dong8chao3@163.com')
              .fontSize(16)
              .fontColor('#007DFF')
              .lineHeight(24)
              .copyOption(CopyOptions.LocalDevice)

            Text('我们将尽快审核并在十五个工作日内答复。')
              .fontSize(16)
              .lineHeight(24)
              .margin({ bottom: 32 })
          }
          .width('100%')
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 8, bottom: 16 })
      }
      .scrollBar(BarState.Auto)
      .scrollable(ScrollDirection.Vertical)
      .edgeEffect(EdgeEffect.Spring)
    }
    .title('隐私声明')
    .hideBackButton(false)
    .onBackPressed(() => {
      this.navPathStack.pop();
      return true;
    })
  }
}