// 作品缩略卡片：8×8 抽样缩略图、名称、更新时间与打开/删除操作
import { COLS } from '../model/PixelModel';

@Component
export struct WorkThumb {
  @Prop name: string = '';
  @Prop cells: string[] = [];
  @Prop updatedAt: string = '';
  @Prop filled: number = 0;
  onLoad: () => void = () => {};
  onDelete: () => void = () => {};
  private grid: number[] = [0, 1, 2, 3, 4, 5, 6, 7];

  private thumbColor(r: number, c: number): string {
    const idx = r * 2 * COLS + c * 2;
    if (this.cells[idx] && this.cells[idx].length > 0) {
      return this.cells[idx];
    }
    return '#F2F3F5';
  }

  build() {
    Column({ space: 8 }) {
      Column({ space: 1 }) {
        ForEach(this.grid, (r: number) => {
          Row({ space: 1 }) {
            ForEach(this.grid, (c: number) => {
              Column()
                .width(10)
                .height(10)
                .backgroundColor(this.thumbColor(r, c));
            });
          }
        });
      }.padding(4).backgroundColor(Color.White).borderRadius(8);

      Text(this.name).fontSize(15).fontWeight(FontWeight.Bold).maxLines(1).width('100%');
      Text(`${this.filled} 格 · ${this.updatedAt}`).fontSize(11).fontColor('#888888').width('100%');

      Row({ space: 8 }) {
        Button('打开').layoutWeight(1).backgroundColor('#3B7DD8').onClick(this.onLoad);
        Button('删除').layoutWeight(1).backgroundColor('#E53935').onClick(this.onDelete);
      }.width('100%');
    }.padding(12).backgroundColor('#FFFFFF').borderRadius(14).width('100%');
  }
}
