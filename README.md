# Local Game Launcher 本機遊戲啟動器

[English](#english) | [中文](#中文)

## English

A tiny, offline game library for Windows. Point it at the folders where your games live and it shows every game as a cover card; click one to start it. No install, no account, no internet needed.

The interface is available in Traditional Chinese (Cantonese, default), Simplified Chinese, English and Japanese: pick one in **⚙ Settings → Language**.

### Features

- **Auto-scan**: each subfolder of a games folder becomes one game. The launcher picks the game's exe and skips helpers such as `UnityCrashHandler`, `Config` and installers. A version or DLC layout like `Game\v1.0` and `Game\DLC - Extra` works too: main folders are tried before `DLC - ...` ones.
- **Covers**: put `<game name>.jpg/png/webp/gif` in `covers\`, or click a game and choose **換封面** (change cover) to pick any image.
- **Two-pane library**: a game list on the left with collapsible categories and search, and a home grid of covers on the right.
- **Sort**: order the list and the cover grid by name (A–Z), recently added or last played. The choice is remembered.
- **Game page**: click a game to see its cover, a play button, "start with MTool", last played, play time, your own description, and where its files are. The ⚙ button opens the same menu as right-click.
- **Right-click menu**: right-click any game (in the list, the grid or its page) for Play, Start with MTool, Open file location, Add files to the game folder, Copy path, Properties, Change cover, Edit description, Rename, Remove from library and Uninstall.
- **Rename / remove / uninstall**: renaming only changes the name shown in the launcher (the folder stays as it is; cover, play time and description follow the new name). Remove hides a game without touching its files and can be undone in ⚙ Settings. Uninstall shows the folder and its size, asks to confirm, then moves the folder to the Recycle Bin.
- **Review new games**: when the launcher finds new folders in your games folders, it lists them first. Check the name, which exe to start and the category, untick anything that is not a game, then confirm. Nothing new is added to the library until you confirm. The list also says how many exe files were found and how many games they make: a folder that holds several games is split into one entry each, named after the folder its exe is in (or kept as versions of one game, your choice). Right-click a game → **重新分析呢個資料夾** (Analyse this folder again) to redo it.
- **Several versions of one game**: put each version in its own subfolder of the game's folder (for example `Game\v1.0`, `Game\DLC - Append.1`). The game shows as one card, and its page has a **Version** list to pick which one to start; the choice is remembered.
- **Play time**: games started from the launcher record when they were last played and for how long. A game that relaunches itself through another program may be under-counted.
- **Import archives** (top bar **＋ 加遊戲** → **匯入 zip → category**): pick one or more zip/rar/7z files, with an optional password. They are extracted into a games folder, extra wrapper folders are removed, and the archive is moved to your archive folder (`Game Zips\<game>` by default). If the extracted game contains more archives, they are listed so you can pick which to extract too, and this repeats for archives inside those. Passwords can be remembered (encrypted for your Windows account in `passwords.dat`); remembered ones are offered in a list and tried automatically.
- **Add by exe** (**＋ 加遊戲** → **揀 exe 加遊戲**): add a game that lives anywhere by picking its exe, and choose which category it appears under. Nothing is moved. Each category also has a **＋** button that adds a game straight into it.
- **Add a game folder** (**＋ 加遊戲** → **加遊戲資料夾 → category**): pick a game's folder and it is copied into that category's games folder (the original stays where it is), then the library rescans. If a folder with that name is already there, it asks before copying over it.
- **Add files to a game**: right-click a game → **加檔案入遊戲資料夾…** to copy mods, patches, saves or any other files into its folder. If a file with the same name is already there, it asks before replacing it.
- **Settings window (⚙ 設定)**: title, games folders, archive folder, MTool folder, and a filter that hides folders by name.
- Works with XUnity AutoTranslator: if a game folder has a `* (Patch and Run).lnk`, it is used to start the game.
- **Series**: right-click a game → **加入系列…** (Add to series) to group games of one series, in play order. A series shows as one collapsible group at the top of its category, in the list and on the home grid.
- **Themes (🎨 top right)**: three looks, each with its own animated background, in-app logo and app icon (window, taskbar and shortcuts follow the theme; the launcher restarts to apply it):
  - **MiSide**: pink and red, drifting glow, floating hearts, CRT lines and a little glitch.
  - **Cyberpunk**: neon yellow and cyan, a night skyline, a neon floor grid rushing forward, falling data streaks and glitch tears.
  - **Blue Archive**: a bright sky-blue academy look with clouds, halos and sparkles.

  All three are original drawings and effects inspired by the look and feel of those games; no game art, logos or sounds are used. Each theme also has its own font for text, titles and game names: MiSide uses Huninn (粉圓), Cyberpunk uses Rajdhani with Glow Sans for Chinese and Japanese, and Blue Archive uses Glow Sans, with a slanted two-colour title. All are free open-licence fonts, included in `fonts\` with their licences.
- **Start screen**: every theme opens on a title screen with a fingerprint pad in the middle. Touch it (or anywhere) to play a scan, see a welcome message and open the library. It is only for show: nothing is read or stored.
- **No Windows title bar**: the page runs to the top edge of the window. The top bar has its own minimise, maximise and close buttons; drag an empty part of it to move the window, or double-click it to maximise or restore. Scrollbars are hidden; the mouse wheel still scrolls. On Windows 11 the thin window edge takes the theme colour.
- The animated background is one small canvas, capped at about 60 frames a second, and it stops whenever the launcher is not the active window.

### Requirements

- Windows 10/11. It uses the built-in `mshta.exe`.
- [7-Zip](https://www.7-zip.org/), installed at `C:\Program Files\7-Zip\7z.exe`. Only the archive import needs it.
- Optional: MTool, for the "start with MTool" button.

### Getting started

1. Download or clone this repository anywhere, for example `C:\LocalGameLauncher`.
2. Run `LocalGameLauncher.exe`. You can also double-click `LocalGameLauncher.hta`.
3. Open **⚙ 設定**, add your games folders with **＋ 揀資料夾**, then click **儲存** (save).
4. Optional: right-click the exe and choose **Show more options → Pin to taskbar**. So that the open launcher stacks on that pinned icon, run this once afterwards (put in your own shortcut path):
   `LocalGameLauncher.exe /pin "%APPDATA%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\LocalGameLauncher.lnk"`

Your settings (`config.txt`), the list of added games (`extra-games.txt`), play time (`playtime.txt`), descriptions (`descriptions.txt`), series (`series.txt`), your covers and your archives stay on your PC. They are git-ignored.

### Renaming

`LocalGameLauncher.exe` opens the `.hta` file that has the same name. To rename the app, rename both files, for example `MyGames.exe` and `MyGames.hta`.

### Building the exe yourself

The exe is a small wrapper that starts `mshta`. Its source is in `src\LocalGameLauncher.cs`. To build it with the C# compiler that comes with Windows:

```bat
C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe /nologo /target:winexe /win32icon:logo.ico /out:LocalGameLauncher.exe src\LocalGameLauncher.cs
```

### Notes

- MTool cannot be told which game to open. The MTool button opens MTool, selects the game's exe in Explorer and copies its path, so you can drag it in or paste it.
- Windows may one day remove `mshta`. If that happens, this launcher will need a rewrite.
- `mshta` draws pages in software by default, which makes the animated background slow and CPU-heavy. Turn on GPU drawing for `mshta` once (undo by deleting the value):
  `reg add "HKCU\Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_GPU_RENDERING" /v mshta.exe /t REG_DWORD /d 1 /f`
  To keep a still background instead, add `live=0` to `config.txt`.

### What's new (2026-12-24, V1.6)

- No Windows title bar: the launcher has its own minimise, maximise and close buttons, and you drag the top bar to move it.
- Scrollbars are hidden; the mouse wheel still scrolls.
- A font for each theme, used for text, titles and game names. The Blue Archive title is slanted and two-coloured.
- One **＋ 加遊戲** menu in the top bar to import archives, add a game folder or add a game by exe.
- Add files (mods, patches, saves) to a game's folder from its right-click menu.

### What's new (2026-12-06)

- Series grouping with collapsible arrows.
- Theme menu with MiSide, Cyberpunk and Blue Archive styles, each with an animated background.
- The in-app logo and the app icon (window, taskbar, shortcuts) change with the theme.
- Start screen in every theme: touch the fingerprint (or anywhere) for a scan and a welcome message.
- Fix: saving the Settings window no longer resets the theme.

---

## 中文

一個細小、完全離線的 Windows 遊戲庫。告訴它你的遊戲放在哪些資料夾，它就會把每隻遊戲顯示成一張封面卡，點一下就能開遊戲。不用安裝、不用帳戶、不用上網。

介面支援繁體中文（粵語，預設）、簡體中文、英文和日文，可以在 **⚙ 設定 → 語言** 切換。

### 功能

- **自動掃描**：遊戲資料夾裡的每個子資料夾就是一隻遊戲。啟動器會自動找出遊戲的 exe，並略過 `UnityCrashHandler`、`Config`、安裝程式這類輔助程式。像 `Game\v1.0`、`Game\DLC - Extra` 這種分版本或 DLC 的結構也支援，會先找主程式，再找 `DLC - ...` 資料夾。
- **封面**：把 `<遊戲名>.jpg/png/webp/gif` 放進 `covers\`，或者點遊戲後按 **換封面**，選任何一張圖片。
- **雙欄遊戲庫**：左邊是遊戲清單，類別可以收合，也可以搜尋；右邊是封面格的主頁。
- **排序**：清單和封面格可以按名稱（A–Z）、最近加入或最近玩過排列，選擇會被記住。
- **遊戲頁**：點一隻遊戲就會看到封面、開始遊戲按鈕、「用 MTool 開」、上次遊玩、遊玩時間、你自己寫的簡介，以及檔案位置。⚙ 按鈕會打開和右鍵一樣的選單。
- **右鍵選單**：在清單、封面格或遊戲頁上對遊戲按右鍵，可以開始遊戲、用 MTool 開、打開檔案位置、加檔案入遊戲資料夾、複製路徑、內容、換封面、編輯簡介、改名、從遊戲庫移除、解除安裝。
- **改名／移除／解除安裝**：改名只會改啟動器顯示的名稱，資料夾不會變；封面、遊玩時間和簡介會跟著新名稱。移除只會把遊戲從遊戲庫隱藏，不會刪檔案，可以在 ⚙ 設定裡還原。解除安裝會先顯示資料夾和大小，確認後才把資料夾放進資源回收筒。
- **檢查新遊戲**：啟動器在遊戲資料夾找到新資料夾時，會先列出來給你檢查名稱、用哪個 exe 開和類別，不是遊戲的可以取消勾選，確認後才會加入遊戲庫。清單也會顯示找到多少個 exe、算成多少隻遊戲：一個資料夾裡有幾隻遊戲時會分開加入，並用 exe 所在的資料夾命名（也可以選擇當作同一隻遊戲的不同版本）。在遊戲上按右鍵 → **重新分析呢個資料夾** 可以重做。
- **同一隻遊戲多個版本**：把每個版本放在遊戲資料夾裡各自的子資料夾（例如 `Game\v1.0`、`Game\DLC - Append.1`）。遊戲庫只會顯示一張卡，遊戲頁有 **版本** 選單讓你選要開哪一個，選擇會被記住。
- **遊玩時間**：從啟動器開的遊戲會記錄上次遊玩的時間和玩了多久。如果遊戲會經另一個程式重新啟動，時間可能會少算。
- **匯入壓縮檔**（頂部 **＋ 加遊戲** → **匯入 zip → 類別**）：一次選一個或多個 zip/rar/7z，可以輸入密碼。它會解壓到遊戲資料夾、拿走多餘的外層資料夾，再把壓縮檔搬到你的壓縮檔資料夾（預設是 `Game Zips\<遊戲名>`）。如果解壓後裡面還有壓縮檔，會列出來讓你選要不要再解壓，裡面再有的話會重複這個步驟。密碼可以記住（用你的 Windows 帳戶加密，存在 `passwords.dat`），之後會列出來給你選，也會自動試。
- **用 exe 加遊戲**（**＋ 加遊戲** → **揀 exe 加遊戲**）：遊戲放在任何地方都可以，選它的 exe 就能加入，還可以選它顯示在哪個類別。遊戲不會被搬走。每個類別旁邊也有一個 **＋** 按鈕，可以直接把遊戲加進該類別。
- **加遊戲資料夾**（**＋ 加遊戲** → **加遊戲資料夾 → 類別**）：選一個遊戲資料夾，它會被複製到該類別的遊戲資料夾（原本那份不會動），然後重新掃描。如果那裡已經有同名資料夾，會先問你才複製。
- **加檔案入遊戲**：在遊戲上按右鍵 → **加檔案入遊戲資料夾…**，可以把 mod、補丁、存檔或任何檔案複製到遊戲資料夾。如果已經有同名檔案，會先問你才取代。
- **設定視窗（⚙ 設定）**：標題、遊戲資料夾、壓縮檔資料夾、MTool 資料夾，以及按名稱隱藏資料夾的過濾器。
- 支援 XUnity AutoTranslator：如果遊戲資料夾裡有 `* (Patch and Run).lnk`，就會用它來開遊戲。
- **系列**：在遊戲上按右鍵 → **加入系列…**，可以把同一系列的遊戲按遊玩次序歸成一組。系列會在類別最上面顯示成一個可以收合的組，清單和主頁都一樣。
- **風格（右上角 🎨）**：三種風格，各自有動態背景、程式內 logo 和程式圖示（視窗、工作列和捷徑都會跟著風格換；換風格時啟動器會自動重開）：
  - **MiSide**：粉紅色，飄動的光暈、浮起的心心、CRT 掃描線同少少 glitch。
  - **Cyberpunk**：霓虹黃同青色，夜景天際線、向前衝的霓虹地網格、落下的數據光線同 glitch 撕裂。
  - **Blue Archive**：光亮的天藍色學園風，有雲、光環同閃光。

  三種風格都是原創的繪圖和效果，只是參考這些遊戲的感覺，沒有用到遊戲的美術、logo 或聲音。每個風格的文字、標題和遊戲名都有自己的字體：MiSide 用粉圓（Huninn），Cyberpunk 用 Rajdhani 配 Glow Sans 中日文字，Blue Archive 用 Glow Sans，標題打斜兼分兩種顏色。全部都是免費的開源授權字體，連同授權放在 `fonts\`。
- **開始畫面**：每個風格開機都有標題畫面，正中間有個指紋。撳指紋（或者任何地方）會播掃描動畫、彈出歡迎訊息，然後進入遊戲庫。只係裝飾，唔會讀取或者儲存任何嘢。
- **沒有 Windows 標題列**：畫面一直延伸到視窗最頂。頂部有自己的縮小、放大和關閉按鈕；拖頂部的空位就可以移動視窗，雙擊就會放大或者還原。捲軸已經隱藏，滑鼠滾輪照樣可以捲動。在 Windows 11，視窗的幼邊會跟著風格顏色。
- 動態背景只是一個細小的 canvas，最多大約每秒 60 格，啟動器不是使用中的視窗時會自動停止。

### 需求

- Windows 10/11。它使用系統內建的 `mshta.exe`。
- [7-Zip](https://www.7-zip.org/)，安裝在 `C:\Program Files\7-Zip\7z.exe`。只有匯入壓縮檔才需要。
- 可選：MTool，用於「用 MTool 開」按鈕。

### 開始使用

1. 把這個 repository 下載或 clone 到任何位置，例如 `C:\LocalGameLauncher`。
2. 執行 `LocalGameLauncher.exe`，也可以直接點兩下 `LocalGameLauncher.hta`。
3. 打開 **⚙ 設定**，用 **＋ 揀資料夾** 加入你的遊戲資料夾，然後按 **儲存**。
4. 可選：在 exe 上按右鍵，選 **顯示更多選項 → 釘選到工作列**。之後執行一次以下指令（換成你自己的捷徑路徑），開著的啟動器就會疊在釘選的圖示上：
   `LocalGameLauncher.exe /pin "%APPDATA%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\LocalGameLauncher.lnk"`

你的設定（`config.txt`）、自己加的遊戲清單（`extra-games.txt`）、遊玩時間（`playtime.txt`）、簡介（`descriptions.txt`）、系列（`series.txt`）、封面和壓縮檔都只留在你的電腦，已經被 git 忽略。

### 改名

`LocalGameLauncher.exe` 會打開同名的 `.hta` 檔。想改名的話，兩個檔案一起改，例如 `MyGames.exe` 和 `MyGames.hta`。

### 自己編譯 exe

exe 只是一個啟動 `mshta` 的小程式，原始碼在 `src\LocalGameLauncher.cs`。用 Windows 內建的 C# 編譯器就能編譯：

```bat
C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe /nologo /target:winexe /win32icon:logo.ico /out:LocalGameLauncher.exe src\LocalGameLauncher.cs
```

### 注意

- MTool 不能從外面指定要開哪隻遊戲。按 MTool 按鈕會打開 MTool、在檔案總管選好遊戲的 exe，並複製它的路徑，你可以把它拖進去或貼上。
- Windows 將來可能會移除 `mshta`。到時這個啟動器就需要重寫。
- `mshta` 預設用軟件繪圖，動態背景會很慢又食 CPU。執行一次以下指令就會為 `mshta` 開啟 GPU 繪圖（刪除這個值就會還原）：
  `reg add "HKCU\Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_GPU_RENDERING" /v mshta.exe /t REG_DWORD /d 1 /f`
  想要靜態背景的話，在 `config.txt` 加一行 `live=0`。

### 更新內容（2026-12-24，V1.6）

- 沒有 Windows 標題列：啟動器有自己的縮小、放大和關閉按鈕，拖頂部就可以移動視窗。
- 捲軸已經隱藏，滑鼠滾輪照樣可以捲動。
- 每個風格都有自己的字體，用於文字、標題和遊戲名。Blue Archive 的標題打斜兼分兩種顏色。
- 頂部只有一個 **＋ 加遊戲** 選單，可以匯入壓縮檔、加遊戲資料夾或者用 exe 加遊戲。
- 在遊戲的右鍵選單可以加檔案（mod、補丁、存檔）入遊戲資料夾。

### 更新內容（2026-12-06）

- 系列分組，可以用箭咀收合。
- 風格選單：MiSide、Cyberpunk、Blue Archive 三種風格，各自有動態背景。
- 程式內 logo 和程式圖示（視窗、工作列、捷徑）會跟著風格換。
- 每個風格都有開始畫面：撳指紋（或者任何地方）會掃描再彈出歡迎訊息。
- 修正：喺設定視窗按儲存唔會再重設風格。

## License

MIT, except the fonts in `fonts\` (Glow Sans, Huninn, Rajdhani): they are under the SIL Open Font License 1.1, see `fonts\OFL-*.txt`.

`fonts\` 入面的字體（Glow Sans、粉圓 Huninn、Rajdhani）不屬於 MIT，而是用 SIL Open Font License 1.1，詳見 `fonts\OFL-*.txt`。
