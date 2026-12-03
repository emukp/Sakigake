# 任天堂红白机游戏 《魁！男塾 疾風一号生》 汉化

## 游戏信息
    https://nescartdb.com/profile/view/3831/sakigake-otoko-juku-shippu-ichi-gou-sei

## 汉化流程

汉化没有重写引擎，只动四处：
  换掉脚本数据区、把 CHR 从 128 KiB 扩到 256 KiB 塞进汉字字库、跟着原引擎的换库时机把字库块映射进 BG0/BG1、战斗菜单直接改写名字表格子。

汉化过程是“原版 ROM → TSV → 生成资源 → 汇编”。

```
 text/dialogue_cn.tsv
             │
             │  python3 tools/build_text.py --emit-src
             ▼
 src/gen/{PRG6_text_cn,PRG7_fontbank_cn,PRG7_menu_cn}.asm + chr_cn.bin
             │
             │  rm -f src/saki.o && make（ca65 + ld65）
             ▼
      out/saki.nes（384 KiB）
```

### 1. 提取原文

`text/dialogue.tsv`中`jp_hex` 列是原版 ROM 的原始字节。
它读 PRG6 的三张表：脚本指针表 `$8D91`（54 条）、
replyA `$8D1F`（8 条）、replyB `$8D2F`（8 条），按引擎派发表 `$92F7` 把控制码解码成
`{FB:nn}`、`{FA}`、`{F8}`、`{F9:nn}`、`{FC}`、`{F7}`、`{FD}`、`{FE}`、`{FF}` 等记号，
未识别字形记成 `<xx>`。

TSV 七列：`id`、`table`、`offset`、`jp_hex`、`jp_text`、`cn_text`、`note`

### 2. 翻译

译文存在 [text/dialogue_cn.tsv](text/dialogue_cn.tsv) 里。

规则（详见 [text/README.md](text/README.md)）：

### 3. 生成资源

```sh
python3 tools/build_text.py --emit-src   # 写 src/gen/
python3 tools/build_text.py              # 只写 out/gen/ 预览，不动 src/gen
```

产物与它替换的原版区域：

| 产物 | 生成内容 | 落到 ROM 的位置 |
|---|---|---|
| `src/gen/PRG6_text_cn.asm` | replyA/replyB 表与字符串、54 条脚本指针 + 正文 | PRG6 `$8D1F-$92A7` |
| `src/gen/PRG7_fontbank_cn.asm` | `CnFontBankTable` / `CnFontBankTableBG1`：54 条脚本各自的 BG0/BG1 字库块号（108 B） | PRG7 `$DF5D` |
| `src/gen/PRG7_menu_cn.asm` | 战斗 SELECT 菜单的 27 格中文图块号 + 原始假名格（备份用于关闭菜单时还原） | PRG7 `$DEB5` |
| `src/gen/chr_cn.bin` | 128 KiB 字库：块 `$80-$B4` 对话字库、`$B5` 8×8 菜单、`$B6` 换人提示 | CHR 块 `$80-$FF` |

字形来源：对话用 `fonts/400-native-8x12.bdf`，每个 8×12 汉字拆成上下两块 8×8 图块（引擎本来就对每个字符写一对垂直排列的图块）；
菜单与换人提示用`fonts/fusion-pixel-8px-monospaced-zh_hans.bdf`。
转换逻辑在[bdf2nes.py](tools/bdf2nes.py)。字符分配、块分配、预算检查、窗口边框自检都在[build_text.py](tools/build_text.py)。

### 4. 汇编

```sh
rm -f src/saki.o && make      # 改了 src/gen/* 之后必须删 saki.o
```

`make` 用 ca65/ld65 按 [src/ld65.cfg](src/ld65.cfg) 链接。相对基线，构建配置改了三处：

- `src/header.asm`：iNES 头 CHR 大小字节 `$10` → `$20`（16 → 32 个 8 KiB bank）；
- `src/ld65.cfg`：`CHR` 段 `size=$20000` → `$40000`；
- `src/chr.asm`：在 `chr.bin` 之后再 `.incbin "gen/chr_cn.bin"`。

产物 `out/saki.nes` = 16 B 头 + 128 KiB PRG + 256 KiB CHR = 393232 字节。

## 程序侧改动

### 内存变量（[src/DEFS.asm](src/DEFS.asm)）

| 地址 | 名称 | 用途 |
|---|---|---|
| `$0133` | `CnScriptId` | 当前消息的脚本号（0-53），换库/字库表索引 |
| `$0134` | `CnMenuPatched` | 战斗菜单格当前是否已被改成中文（用于关闭时还原） |
| `$0135` | `CnMenuCellCtr` | 菜单格计数器 |
| `$0136` | `CnPrevScriptId` | 上一条消息的脚本号（另一窗口还留在屏上，仍用旧块） |

**不要用 `$0140-$0147`**：那是游戏自己保存的回合/卷轴布局，`LoadRoundDefaults` 会把它拷回 `$2F-$36`（X 卷轴低字节），
`$0148-$0151` 是 `$AE-$B7` 的备份。早期把脚本号放在 `$0140` 导致换回合后镜头横跳、角色被画到屏外。

### 补丁清单

PRG6（可切换 bank，`$8000-$BFFF`）：

| 地址 | 原内容 | 汉化后 |
|---|---|---|
| `$8D1F-$92A7` | 日文 reply 表 + 54 条脚本 | `.include "gen/PRG6_text_cn.asm"`（整段替换） |
| `$92AB` | `FUN_PRG6__92ab`：脚本初始化 | `jsr CnScriptInit` + NOP |
| `$93EE-$93FE` | 字形码 → 上下两个图块号：码 ≥`$80` 时上半块固定 `$3B`/`$3C`（按 `$BF` 分段），下半块 = 码 `&$3F` | 新映射：`slot=c&$3F`，图块 = `2·slot`（码的 bit6 置位表示 BG1，再加 `$40`），上下块连续；17 字节内排下，余 1 字节 NOP |
| `$AE3D` | 换人提示的 4×3 假名格图 | 只留 `09 2F 15 0C` 四个格，其余清空（配字库块 `$B6`） |
| `$BF6F-$BFFF` | `$FF` 填充 | 新增子程序 `CnScriptInit`：保存脚本号到 `$0133`/`$0136`，再执行原来的初始化 |

PRG7（固定 bank，`$C000-$FFFF`）：

| 地址 | 原内容 | 汉化后 |
|---|---|---|
| `$DE1D-$DE6B` | `$00` 填充 | `CnMenuNmi`：NMI 里重写/还原 NT B 的 27 个菜单格 |
| `$DE72-$DE7B` | 原数据 | `CnPpuUpdateNote`：整屏 PPU 刷新前清 `CnMenuPatched`，再跳 `SetChrBanks` |
| `$DEB5-$DEED` | `$00` 填充 | 生成的菜单格表（中文格 / 原始假名格 / 行地址） |
| `$DF0D-$DF4C` | `$00` 填充 | `CnShadowBanks01`：`SetChrBanks` 的 BG0/BG1 映射钩子 |
| `$DF5D-$DFFF` | `$00` 填充 | 生成的两张字库块表（108 B）+ `CnChrSetup` |
| `$E210-$E212` | `jsr RestorePpuCtrlScroll` | `jsr CnMenuNmi`（它的每个出口都 `jmp RestorePpuCtrlScroll`） |
| `$E5A8-$E5B2` | `lda #$0E/sta $0137/lda #$0D/sta $0138` | `jsr CnChrSetup`（分屏 IRQ 里按脚本换字库） |
| `$E87F-$E88A` | `SetChrBanks` 直接写 BG0/BG1 | `jsr CnShadowBanks01` |
| `$E9F4-$E9F6` | `jsr SetChrBanks` | `jsr CnPpuUpdateNote` |

### 换库时机

引擎对 CHR bank 的写入点很集中，汉化就是在这几个点上把“假名字库”换成“脚本字库块”：

1. **对话开始**（`CnScriptInit`）：记下脚本号，供后面查表；
2. **分屏 IRQ**（`CnChrSetup`）：BG0=`$0137`、BG1=`$0138` 换成该脚本的字库块对；
   `SplitModeSelect=3`（战斗 SELECT 菜单打开）时改映射 8×8 菜单块；
3. **每帧 NMI 的 `SetChrBanks`**（`CnShadowBanks01`）：仅当 shadow 是假名字库
   `$0E/$0D`（整屏文字布局：战斗窗口 1/2、菜单）时替换成脚本字库块，其它布局不动；
4. **NMI 里的菜单格**（`CnMenuNmi`）：菜单打开时**每帧**重写那 27 格，离开模式 3 时
   再写回原假名格。之所以不用“已补丁”标志做边沿触发：对话窗口打开时游戏会不经
   `PpuUpdateMode` 路径重画 HUD/书法字格，边沿触发会把原假名格子漏回屏幕（菜单花掉）。

两个特例：

- `SplitModeSelect=2` 且对话窗口在下半屏（游标高字节 `$0227=$22`，布局 0/3）时，
  上半屏仍是原版假名 UI，此时把换人弹窗 `かわる/つづける` 用字库块 `$B6` 显示成“换人/继续”；
- 分屏 2 的另一半屏幕显示的是**上一条**消息，所以 `CnChrSetup` 会用
  `CnPrevScriptId` 映射它的字库块，避免残留文字变成乱码。

## 目录结构

```
src/            反汇编源码（PRG0-PRG7、DEFS 变量、chr、ld65.cfg）
src/gen/        由 build_text.py 生成，勿手改
text/           对话 TSV 与翻译规则（text/README.md）
fonts/          BDF 字库（8×12 对话 / 8×8 菜单）及其 OFL 许可
tools/          构建脚本（见下表）
out/            构建产物（saki.nes、text_report.md、gen/ 预览）
```

| 脚本 | 作用 | 需要原版 ROM |
|---|---|---|
| [tools/build_text.py](tools/build_text.py) | `text/*.tsv` + `src/chr.bin` + 字库 → `src/gen/*`（唯一构建必需的脚本） | 否 |
| [tools/bdf2nes.py](tools/bdf2nes.py) | BDF → NES 图块，被 `build_text.py` import；也可单独跑预览图 | 否 |
| [tools/verify_layout.py](tools/verify_layout.py) | 与原始 ROM 逐字节比对，差异必须落在白名单内 | 是 |

即：**只改翻译后重建**只要 `build_text.py`（和它依赖的 `bdf2nes.py`）；`verify_layout.py` 是可选的自检。

### 免责声明

本项目仅供学习、研究与个人汉化交流，请勿用于销售、付费下载或其他商业用途。

## 致谢

- [Fusion Pixel Font](https://github.com/TakWolf/fusion-pixel-font) -- 缝合像素 8x8 点阵字体 
- [MuzaiPixel](https://github.com/DWNfonts/MuzaiPixel) -- 目哉像素 8x12 字体 
- [NESdev Wiki](https://www.nesdev.org/) -- NES 开发资料
- [CC65](https://github.com/cc65/cc65) -- 6502 汇编反汇编套件
