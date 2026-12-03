// 启动欢迎页：应用入口，点击底部进入按钮跳转画布编辑主页
import { router } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

interface DecoBlock {
  x: number;
  y: number;
  size: number;
  opacity: number;
  color: string;
}

@Entry
@Component
struct SplashPage {
  private deco: DecoBlock[] = [
    { x: 36, y: 70, size: 18, opacity: 0.25, color: '#FFFFFF' },
    { x: 72, y: 120, size: 10, opacity: 0.35, color: '#FDD835' },
    { x: 300, y: 90, size: 14, opacity: 0.22, color: '#FFFFFF' },
    { x: 330, y: 150, size: 22, opacity: 0.18, color: '#FFFFFF' },
    { x: 40, y: 560, size: 24, opacity: 0.16, color: '#FFFFFF' },
    { x: 90, y: 610, size: 12, opacity: 0.3, color: '#FFD54F' },
    { x: 300, y: 580, size: 16, opacity: 0.22, color: '#FFFFFF' },
    { x: 340, y: 640, size: 10, opacity: 0.3, color: '#FDD835' }
  ];
  private logoColors: string[] = ['#000000', '#FFFFFF', '#E53935', '#1E88E5'];

  private enter(): void {
    router.replaceUrl({ url: 'pages/Index' })
      .then(() => {
        console.info('Succeeded in entering the editor.');
      })
      .catch((err: BusinessError) => {
        console.error(`Failed to jump. Code: ${err.code}, message: ${err.message}`);
      });
  }

  build() {
    Stack({ alignContent: Alignment.Center }) {
      // 装饰像素方块
      ForEach(this.deco, (block: DecoBlock) => {
        Column()
          .width(block.size)
          .height(block.size)
          .position({ x: block.x, y: block.y })
          .opacity(block.opacity)
          .backgroundColor(block.color)
          .borderRadius(4);
      }, (block: DecoBlock) => `${block.x}-${block.y}`);

      Column() {
        // 中部标题区
        Column({ space: 22 }) {
          Row({ space: 8 }) {
            ForEach(this.logoColors, (color: string) => {
              Column()
                .width(26)
                .height(26)
                .backgroundColor(color)
                .borderRadius(5)
                .border({ width: 2, color: 'rgba(255,255,255,0.6)' });
            }, (color: string) => color);
          }

          Text('像素工坊')
            .fontSize(54)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
            .letterSpacing(8);

          Text('PIXEL FORGE · 16×16 像素画创作与作品管理')
            .fontSize(14)
            .fontColor('#EDEDF5')
            .letterSpacing(1);
        }
        .alignItems(HorizontalAlign.Center)
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center);

        // 底部进入按钮
        Button('进入创作')
          .width(180)
          .height(48)
          .fontSize(17)
          .fontWeight(FontWeight.Medium)
          .backgroundColor(Color.White)
          .fontColor('#5B5FC7')
          .borderRadius(24)
          .margin({ bottom: 48 })
          .onClick(() => this.enter());
      }
      .width('100%')
      .height('100%');
    }
    .width('100%')
    .height('100%')
    .linearGradient({ angle: 155, colors: [['#4E5CC9', 0], ['#7A5FC4', 0.55], ['#E86FA0', 1]] });
  }
}
