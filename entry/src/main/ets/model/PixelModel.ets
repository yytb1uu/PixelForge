// 像素画数据模型：作品结构、画布规格、调色板与工具方法

export interface PixelWork {
  id: string;
  name: string;
  cells: string[];
  updatedAt: string;
}

export interface Draft {
  id: string;
  name: string;
  cells: string[];
}

export const COLS: number = 16;
export const ROWS: number = 16;
export const CELL_COUNT: number = COLS * ROWS;

export const PALETTE: string[] = [
  '#000000', '#424242', '#9E9E9E', '#FFFFFF',
  '#E53935', '#FF8A65', '#FFB300', '#FDD835',
  '#43A047', '#26A69A', '#1E88E5', '#3F51B5',
  '#8E24AA', '#EC407A', '#795548', '#A1887F',
  '#FFCDD2', '#B3E5FC', '#C8E6C9', '#F8BBD0'
];

// 生成空白画布：空字符串表示未上色
export function emptyCells(): string[] {
  const cells: string[] = [];
  for (let i = 0; i < CELL_COUNT; i++) {
    cells.push('');
  }
  return cells;
}

export function nowTime(): string {
  const d = new Date();
  const pad = (n: number): string => n < 10 ? `0${n}` : `${n}`;
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())} ` +
    `${pad(d.getHours())}:${pad(d.getMinutes())}`;
}

export function makeId(): string {
  return `w_${Date.now()}_${Math.floor(Math.random() * 100000)}`;
}

export function countFilled(cells: string[]): number {
  let n = 0;
  for (let i = 0; i < cells.length; i++) {
    if (cells[i].length > 0) {
      n++;
    }
  }
  return n;
}

export function cloneCells(cells: string[]): string[] {
  return cells.slice();
}
