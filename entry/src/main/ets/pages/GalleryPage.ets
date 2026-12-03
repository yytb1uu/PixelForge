// 作品库：查看全部作品，打开继续编辑或删除
import { router } from '@kit.ArkUI';
import { Context } from '@kit.AbilityKit';
import { PixelWork, Draft, emptyCells, cloneCells, countFilled } from '../model/PixelModel';
import { PreferenceStore, StoreKey } from '../store/PreferenceStore';
import { WorkThumb } from '../components/WorkThumb';

@Entry
@Component
struct GalleryPage {
  @State works: PixelWork[] = [];
  @State loaded: boolean = false;
  private store: PreferenceStore = new PreferenceStore();

  async aboutToAppear(): Promise<void> {
    const context = getContext(this) as Context;
    await this.store.init(context);
    await this.reload();
    this.loaded = true;
  }

  onPageShow(): void {
    if (this.loaded) {
      this.reload();
    }
  }

  private async reload(): Promise<void> {
    this.works = await this.store.loadJson<PixelWork[]>(StoreKey.WORKS, []);
  }

  private openWork(work: PixelWork): void {
    const draft: Draft = { id: work.id, name: work.name, cells: cloneCells(work.cells) };
    this.store.saveJson(StoreKey.DRAFT, draft);
    router.back();
  }

  private deleteWork(id: string): void {
    this.works = this.works.filter((w: PixelWork) => w.id !== id);
    this.store.saveJson(StoreKey.WORKS, this.works);
  }

  private goBack(): void {
    router.back();
  }

  build() {
    Column({ space: 14 }) {
      Row({ space: 8 }) {
        Text('作品库').fontSize(22).fontWeight(FontWeight.Bold).layoutWeight(1);
        Button('返回').backgroundColor('#6B7280').onClick(() => this.goBack());
      }.width('100%');

      if (this.works.length === 0) {
        Column({ space: 10 }) {
          Text('暂无已保存的作品').fontSize(15).fontColor('#999999');
          Text('回到编辑器绘制像素画，保存后会显示在这里').fontSize(13).fontColor('#BBBBBB');
        }.width('100%').padding(40);
      } else {
        List({ space: 12 }) {
          ForEach(this.works, (work: PixelWork) => {
            ListItem() {
              WorkThumb({
                name: work.name,
                cells: work.cells,
                updatedAt: work.updatedAt,
                filled: countFilled(work.cells),
                onLoad: () => this.openWork(work),
                onDelete: () => this.deleteWork(work.id)
              });
            }
          }, (work: PixelWork) => work.id);
        }.layoutWeight(1).width('100%');
      }
    }.padding(12).width('100%').height('100%').backgroundColor('#F5F6F8');
  }
}
