# Copilot 使用指引（專案特化）

目的：讓 AI 編碼助理在本 repo 中快速上手，說明專案架構、常用建置/執行流程、以及專案特有慣例與範例。

1) 大局觀
- 此專案為以 C 為主的小型範例/練習集，包含靜態與動態函式庫、以及數個可執行檔（例如 p352、p366）。主要路徑與元件：
  - [includes](includes)：公共標頭（例如 [includes/hfcal.h](includes/hfcal.h)）。
  - [my_lib](my_lib)：編譯輸出或本地共享/靜態函式庫放置處。
  - 主要原始碼檔： [p352.c](p352.c)、[p366.c](p366.c)、[encrypt.c](encrypt.c)、[checksum.c](checksum.c)、[hfcal.c](hfcal.c)、[hfcal_UK.c](hfcal_UK.c)
  - `makefile`：專案可能包含的組建指令（查看 [makefile](makefile)）。

2) 為何這樣設計（快速理解）
- 專案演示如何把共用功能打包成靜態庫（`lib*.a`）或動態庫（`.dylib`），並在不同執行檔中透過 `-I`、`-L`、`-l` 連結。編輯器與建置指令會依來源檔與 header 存放位置決定編譯選項。

3) 關鍵建置 / 執行步驟（具體範例）
- 編譯單一源檔並指定 include 路徑：
```
cc -I./includes -c hfcal.c -o hfcal.o
```
- 建立靜態函式庫：
```
ar -rcs libhfsecurity.a encrypt.o checksum.o
```
- 連結使用本地靜態庫或動態庫：
```
clang p352.c -L./my_lib -lhfsecurity -o p352
cc p366.o -L./my_lib -lhfcal -o p366
```
- mac 上產生動態函式庫（注意 `-fPIC` 與 `-shared`）：
```
cc -I./includes -fPIC -c hfcal_UK.c -o hfcal.o
cc -shared hfcal.o -o ./my_lib/libhfcal.dylib
```
- VS Code 預設的建置 task（可直接執行單一檔案）：任務標籤 `C/C++: clang 建置使用中檔案`（在工作區 task 中可見）。

4) 專案慣例與重要細節
- 標頭包含：優先以 `-I` 指定本地 [includes](includes) 位置，編譯時編譯器會先查找該路徑再回退到系統標頭。範例：`#include "hfcal.h"` 配合 `-I./includes`。
- 靜態庫命名：以 `lib<name>.a` 命名（例如 `libhfsecurity.a`）；使用 `ar -t` 列出內容，或 `ar -x` 解出檔案。
- mac 平台注意：可執行檔中會記錄動態函式庫完整路徑；編譯時若改變路徑需更新連結位置或使用 `install_name_tool`（若需要）。

5) 修改建議（AI 編碼助理行為準則）
- 若變動 header 檔（`includes/*`），請同時更新並重新編譯依賴該 header 的 object 檔與庫（`ar`/`cc -shared` 流程）。
- 若新增或改動函式庫，務必使用 `-fPIC`（產生共享庫時）並在 `my_lib/` 放置新檔以供測試用的 `-L` 查找。
- 不要更動既有靜態庫命名慣例（`lib*.a`），以免破壞現有連結命令。

6) 調試與執行
- 常用快速測試：編譯目標後直接執行 `./p352` 或 `./p366`（視目標檔存在性）。工作區中已有 p352 和 p366 的建置範例。
- 若遇到連結錯誤，檢查 `-L` 路徑、`-l` 名稱，以及是否需要 `-fPIC` 或重新建立靜態庫。

7) 參考檔案（優先閱讀）
- [README.md](README.md)：專案說明與範例命令。
- [makefile](makefile)：自動化建置（若存在，優先使用）。
- 來源程式與標頭：請閱讀 [p352.c](p352.c)、[p366.c](p366.c)、[encrypt.c](encrypt.c)、[checksum.c](checksum.c)、[hfcal.c](hfcal.c)、[includes/hfcal.h](includes/hfcal.h)

8) 合併既有指令檔
- 專案中目前沒有 `.github/copilot-instructions.md` 或類似 agent 檔案；若未來加入其他 agent 規範，請以此檔為基礎整合，保留專案特定範例與建置命令。

---
請檢視此草案並告訴我是否要加入其他專案特有細節（例如 makefile 內容、特定平台的 run-instructions，或更多範例）。
