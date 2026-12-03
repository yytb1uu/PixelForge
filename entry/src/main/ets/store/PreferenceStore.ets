// 数据持久化封装：基于 Preferences 将作品列表与当前草稿写入本地文件
import { preferences } from '@kit.ArkData';
import { Context } from '@kit.AbilityKit';

const STORE_NAME = 'pixelforge_store';

export class PreferenceStore {
  private pref: preferences.Preferences | null = null;

  // 初始化 Preferences 实例；Preview 或无持久化环境时降级为内存态，不影响界面渲染
  async init(context: Context): Promise<void> {
    try {
      this.pref = await preferences.getPreferences(context, STORE_NAME);
    } catch (err) {
      this.pref = null;
    }
  }

  // 以 JSON 字符串形式保存对象
  async saveJson(key: string, value: object): Promise<void> {
    if (this.pref === null) {
      return;
    }
    try {
      await this.pref.put(key, JSON.stringify(value));
      await this.pref.flush();
    } catch (err) {
      // 持久化失败时静默保留内存数据，避免界面崩溃
    }
  }

  // 读取并反序列化对象；缺失或解析失败时返回默认值
  async loadJson<T>(key: string, fallback: T): Promise<T> {
    if (this.pref === null) {
      return fallback;
    }
    try {
      const raw = await this.pref.get(key, '') as string;
      if (raw === null || raw.length === 0) {
        return fallback;
      }
      return JSON.parse(raw) as T;
    } catch (err) {
      return fallback;
    }
  }
}

// 持久化键名常量
export interface StoreKeyType {
  WORKS: string;
  DRAFT: string;
}

export const StoreKey: StoreKeyType = {
  WORKS: 'pixel_works',
  DRAFT: 'pixel_draft'
};
