// 调色板与工具选择条：颜色选择、画笔/橡皮切换
import { PALETTE } from '../model/PixelModel';

@Component
export struct PaletteBar {
  @Prop currentColor: string = PALETTE[0];
  @Prop tool: string = 'brush';
  onColor: (color: string) => void = () => {};
  onTool: (tool: string) => void = () => {};

  build() {
    Column({ space: 6 }) {
      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(PALETTE, (color: string) => {
          Column()
            .width(28)
            .height(28)
            .margin(3)
            .backgroundColor(color)
            .borderRadius(15)
            .border({
              width: this.currentColor === color ? 3 : 1,
              color: this.currentColor === color ? '#3B7DD8' : '#DDDDDD'
            })
            .onClick(() => this.onColor(color));
        });
      }.width('100%');

      Row({ space: 10 }) {
        Button('画笔')
          .layoutWeight(1)
          .backgroundColor(this.tool === 'brush' ? '#3B7DD8' : '#F2F3F5')
          .fontColor(this.tool === 'brush' ? Color.White : '#333333')
          .onClick(() => this.onTool('brush'));
        Button('橡皮')
          .layoutWeight(1)
          .backgroundColor(this.tool === 'eraser' ? '#6B7280' : '#F2F3F5')
          .fontColor(this.tool === 'eraser' ? Color.White : '#333333')
          .onClick(() => this.onTool('eraser'));
      }.width('100%');
    }
  }
}
