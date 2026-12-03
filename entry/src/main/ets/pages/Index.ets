// 编辑器主页：画布绘制、调色板/工具、作品保存与草稿恢复
import { router } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { Context } from '@kit.AbilityKit';
import {
  PixelWork, Draft, COLS, ROWS, PALETTE,
  emptyCells, cloneCells, countFilled, nowTime, makeId
} from '../model/PixelModel';
import { PreferenceStore, StoreKey } from '../store/PreferenceStore';
import { PaletteBar } from '../components/PaletteBar';

@Entry
@Component
struct Index {
  @State works: PixelWork[] = [];
  @State cells: string[] = emptyCells();
  @State draftName: string = '';
  @State tool: string = 'brush';
  @State currentColor: string = PALETTE[0];
  @State editingId: string = '';
  @State loaded: boolean = false;
  private store: PreferenceStore = new PreferenceStore();
  private rowIdx: number[] = [];
  private colIdx: number[] = [];

  aboutToAppear(): Promise<void> {
    this.rowIdx = this.makeAxis();
    this.colIdx = this.makeAxis();
    return this.initData();
  }

  private makeAxis(): number[] {
    const arr: number[] = [];
    for (let i = 0; i < ROWS; i++) {
      arr.push(i);
    }
    return arr;
  }

  private async initData(): Promise<void> {
    const context = getContext(this) as Context;
    await this.store.init(context);
    await this.reload();
    this.loaded = true;
  }

  onPageShow(): void {
    if (this.loaded) {
      this.reloadDraft();
    }
  }

  private async reload(): Promise<void> {
    this.works = await this.store.loadJson<PixelWork[]>(StoreKey.WORKS, []);
    await this.reloadDraft();
  }

  private async reloadDraft(): Promise<void> {
    const fallback: Draft = { id: '', name: '', cells: emptyCells() };
    const draft = await this.store.loadJson<Draft>(StoreKey.DRAFT, fallback);
    if (draft.cells && draft.cells.length === this.cells.length) {
      this.cells = cloneCells(draft.cells);
    } else {
      this.cells = emptyCells();
    }
    this.draftName = draft.name || '';
    this.editingId = draft.id || '';
  }

  private persist(): void {
    this.store.saveJson(StoreKey.WORKS, this.works);
    const draft: Draft = { id: this.editingId, name: this.draftName, cells: cloneCells(this.cells) };
    this.store.saveJson(StoreKey.DRAFT, draft);
  }

  private cellColor(r: number, c: number): string {
    const index = r * COLS + c;
    return this.cells[index].length > 0 ? this.cells[index] : '#FAFAFA';
  }

  private paintCell(index: number): void {
    const next = cloneCells(this.cells);
    next[index] = this.tool === 'eraser' ? '' : this.currentColor;
    this.cells = next;
    this.persist();
  }

  private clearCanvas(): void {
    this.cells = emptyCells();
    this.persist();
  }

  private saveWork(): void {
    const name = this.draftName.trim().length > 0 ? this.draftName.trim() : '未命名作品';
    if (this.editingId.length > 0) {
      this.works = this.works.map((w: PixelWork) => {
        if (w.id === this.editingId) {
          const updated: PixelWork = { id: w.id, name: name, cells: cloneCells(this.cells), updatedAt: nowTime() };
          return updated;
        }
        return w;
      });
    } else {
      const work: PixelWork = { id: makeId(), name: name, cells: cloneCells(this.cells), updatedAt: nowTime() };
      this.editingId = work.id;
      this.works = this.works.concat([work]);
    }
    this.draftName = name;
    this.persist();
  }

  private newCanvas(): void {
    this.cells = emptyCells();
    this.draftName = '';
    this.editingId = '';
    this.persist();
  }

  private goGallery(): void {
    router.pushUrl({ url: 'pages/GalleryPage' })
      .then(() => {
        console.info('Succeeded in jumping to the Gallery page.');
      })
      .catch((err: BusinessError) => {
        console.error(`Failed to jump. Code: ${err.code}, message: ${err.message}`);
      });
  }

  @Builder
  sectionTitle(title: string) {
    Text(title).fontSize(15).fontWeight(FontWeight.Bold);
  }

  build() {
    Scroll() {
      Column({ space: 8 }) {
        // 顶部标题与作品库入口
        Row({ space: 8 }) {
          Column({ space: 2 }) {
            Text('像素工坊').fontSize(22).fontWeight(FontWeight.Bold);
            Text('像素画创作与作品管理').fontSize(12).fontColor('#888888');
          }.alignItems(HorizontalAlign.Start).layoutWeight(1);
          Button('作品库').backgroundColor('#3B7DD8').onClick(() => this.goGallery());
        }.width('100%');

        // 作品命名
        Column({ space: 6 }) {
          this.sectionTitle('作品名称');
          TextInput({ text: this.draftName, placeholder: '给这幅像素画起个名字' })
            .onChange((value: string) => { this.draftName = value; });
        }.padding(10).backgroundColor(Color.White).borderRadius(14).width('100%');

        // 画布
        Column({ space: 6 }) {
          Row({ space: 8 }) {
            Text('画布（16×16）').fontSize(15).fontWeight(FontWeight.Bold).layoutWeight(1);
            Text(`已填 ${countFilled(this.cells)} / 256 格`).fontSize(12).fontColor('#888888');
          }.width('100%');
          Column({ space: 1 }) {
            ForEach(this.rowIdx, (r: number) => {
              Row({ space: 1 }) {
                ForEach(this.colIdx, (c: number) => {
                  Column()
                    .layoutWeight(1)
                    .aspectRatio(1)
                    .backgroundColor(this.cellColor(r, c))
                    .borderRadius(2)
                    .onClick(() => this.paintCell(r * COLS + c));
                }, (c: number) => `${r}-${c}`);
              }.width('100%');
            }, (r: number) => `row-${r}`);
          }.width('100%').padding(2).backgroundColor('#EEEEEE').borderRadius(10);
        }.padding(10).backgroundColor(Color.White).borderRadius(14).width('100%');

        // 调色板与工具
        Column({ space: 6 }) {
          this.sectionTitle('颜色与工具');
          PaletteBar({
            currentColor: this.currentColor,
            tool: this.tool,
            onColor: (color: string) => { this.currentColor = color; },
            onTool: (tool: string) => { this.tool = tool; }
          });
        }.padding(10).backgroundColor(Color.White).borderRadius(14).width('100%');

        // 操作按钮
        Row({ space: 8 }) {
          Button('保存作品').layoutWeight(1).backgroundColor('#3B7DD8').onClick(() => this.saveWork());
          Button('新建画布').layoutWeight(1).backgroundColor('#6B7280').onClick(() => this.newCanvas());
        }.width('100%');
      }.padding(10).width('100%');
    }.width('100%').height('100%').backgroundColor('#F5F6F8');
  }
}
