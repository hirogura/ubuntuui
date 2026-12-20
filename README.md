# ubuntu-UI

Webベースのサーバー管理ツール (現在のバージョン: **v.6.7.1**)。Tailscale内のHTTPS経由でアクセス可能です。
serv-UI (Ubuntu/GRUB/apt) の後継で、連携アプリのソースをすべてこのリポジトリに同梱しています。

## v.6.7.1 の主な変更点

- 分割ウィンドウ (`static/novnc-screen.html` / `static/selfrdp-screen.html`) の中央の区切り線がスムーズに動かせない問題を修正しました。ドラッグ中に左右の iframe がマウスイベントを奪って `mousemove` が途切れていたため、pointer capture で区切り線にイベントを固定し、ドラッグ中は iframe の `pointer-events` を止めるようにしました。あわせて区切り線に `touch-action:none` を付け、タッチでもドラッグできるようにしました。また「両方再読み込み」ボタンの左に「切断」ボタンを追加し、右ペインだけ切断/再接続できるようにしました (noVNC 側は切断中の自動再接続も止めます)。

## v.6.7.0 の主な変更点

- 左サイドバーの「アプリ/設定」の下に「AIブラウザ」項目を追加し、右ペインの専用ページに「OpenCode Desktop」カードを移動しました (cachy-UI v6.5.0〜v6.5.3 の移植)。「リモート操作」タブの VNC カードの案内文も「AIブラウザ」タブ表記に直しています。Ventoy-UI は「アプリ/設定」の Webアプリに残置しています。また「noVNC同時表示」画面に cachy-UI v6.5.2 相当の「半角/全角」ボタンを追加し、IME のオン/オフを切り替えられるようにしました。
- Ventoy-UI を v0.7.1 に上げました (cachy-UI v6.7.0〜v6.7.1 の Ventoy-UI v0.6.0〜v0.7.1 相当の移植)。Windows 11 26H2 の OOBE で「国または地域」「キーボードレイアウト」「2つ目のキーボードレイアウト」で止まらないよう、ロケール4項目は oobeSystem でのみ指定し、specialize では `DeviceRegion=122` (日本)・`BypassNRO=1` を `cmd.exe /c ... || exit 0` で包んで先行設定します (v0.7.0 の `oobe.xml` 配置用PowerShell命令は特殊化失敗の原因になったため入れていません)。`ventoy.json` には `VTOY_WIN11_BYPASS_NRO` と `autosel: 1` も入れます。

## v.6.0.0 の主な変更点

- 「アプリ/設定」の「OpenCode Desktop」カードに「noVNC同時表示」と「SelfRDP同時表示」ボタンと、「最小化で起動する」チェックボックスを追加しました (cachy-UI v5.9.0〜v6.1.3 の移植)。「noVNC同時表示」は OpenCode (左) + このPCの画面 (右・noVNC) の分割ページを別タブで開きます。「SelfRDP同時表示」は右ペインに既存の SelfRDP (RDP) の「リモート操作」タブだけを表示します。
- 「リモート操作」に「VNCで接続」カードを追加しました。RDP サーバー設定なしでこのPCを操作できます。表示サイズは「小 (既定) / 中 / 大」から切り替えられます。VNC サーバーとパスワードは「noVNC同時表示」と共用します。
- VNC サーバーはセッションと導入状況から自動選択します (Wayland: TigerVNC `w0vncserver` / GNOME リモートデスクトップの VNC / 同梱のポータルブリッジ (`portalvnc.py`、xdg ポータル経由で画面取得と RFB 配信を行う) / KRfb、X11: TigerVNC `x0vncserver`・`x0tigervncserver`)。VNC パスワードは自動生成してサーバー側に 0600 で保存するため毎回の入力は不要で、初回認証 (Wayland の画面共有の許可) を一度済ませれば PC 再起動後もダイアログなしで接続できます (restore token を保存)。X11 セッションでは画面共有の許可自体が出ません。VNC 接続も ubuntu-UI と同じ 3355 番経由のため、新しい公開ポートは作りません。
- 「最小化で起動する」は、KDE Plasma では KWin ウィンドウルールで、GNOME (Ubuntu の既定) では最小化用の GNOME Shell 拡張機能で設定します。次に起動するウィンドウから最小化して起動し、タスクバーから通常どおり復元できます。

## v.4.6.1 の主な変更点

- VM Manager の埋め込み表示で「一覧 / SSHターミナル」(トップページへのリンク) を押すと、ubuntu-UI のトップページが入れ子に表示される問題を修正しました。VM Manager のトップページ (`/`) へのリンク・遷移・リダイレクトを `/vmmanager/` 配下に書き換えるようにしています。

## v.4.6.0 の主な変更点

- VM Manager (v.2.6.0) の PCI パススルー欄に「SR-IOV（Intel iGPU）」カードを追加しました。SR-IOV 対応ドライバ（i915-sriov-dkms。Ubuntu では公式 `.deb` を apt で導入し、GRUB のカーネルパラメータ追記と initramfs 再構築まで自動化）の導入、systemd 登録による VF 数の永続化、作成した VF の VM への割当て・解除を行えます。
- VM Manager のグラフィックス設定に「モニタ解像度」項目を追加しました。virtio 系ビデオの起動時初期解像度をプリセットまたは任意の幅×高さで指定できます。

## v.4.5.0 の主な変更点

- VM Manager (v.2.5.0) のグラフィック（ビデオモデル）プルダウンに「VirtIO Native Context」を追加しました。選択時は QEMU の DRM native context（`virtio-vga-gl` + `blob` / `hostmem` + `drm_native_context=on`）が有効化され、メモリ共有（memfd）と `egl-headless` 表示が自動で付与されます。VNC / SPICE(2D) は併用でき、ゲスト Linux カーネル 6.14 以降 / 対応 Mesa と、ホスト側 QEMU / virglrenderer の対応が前提です。

## v.4.4.1 の主な変更点

- 「ディスク」-「ディスク情報」のマウント表示で、1 つのパーティションが複数マウントされている場合にルート (`/`) を優先して表示するようにしました（Disk Manager 側も同様）。

## v.4.4.0 の主な変更点

- 「アプリ/設定」に「スピードテスト」カードを追加しました。Ookla 公式 Speedtest CLI をインストールし、日本のサーバーで下り/上り速度・Ping・ジッタ・パケットロスを計測して結果を表示します。
- 「アプリ/設定」に「OpenCode Desktop」カードを追加しました。公式 CLI (curl インストーラ) と Desktop (`.deb`) を導入し、Tailscale Serve の HTTPS:3379 でテールネット内のみ公開します。ターミナルに送信するインストールコマンドは fish でも実行でき、サービスは必ずログインユーザーで起動します (49374 が待ち受けている場合は停止せずそのまま利用)。Serve 未設定時は原因が分かるメッセージを表示します。ペアリングリンク・パスワード表示・再起動・ヘッドレスブラウザ導入にも対応します。

## v4.3.1 の主な変更点

- ISO ダウンロードを再開可能にしました。失敗時は `.part` ファイルを残して再試行時に `--continue` で途中から再開でき、失敗理由も表示します (Ubuntu ISO / Clonezilla ISO の両方)。
- VM Manager のインストール時に、libvirt/QEMU 実行ユーザーへストレージプールまでの親ディレクトリの通過権限 (ACL の `x`) を付与するようにしました。また、VM ストレージの親ディレクトリが無い場合にもインストールが失敗しないよう先に作成します。

## v4.3.0 の主な変更点

- ubuntu-UI 本体のインストール先を `/opt/ubuntuui` から **`~/workspace/ubuntuui/ubuntuui-main`** に変更しました。個人情報などのデータは `~/workspace/ubuntuui/ubuntuui-data` に保存します。
- 同梱アプリ (selfcode / VM Manager / Easy LXD / SelfRDP / Ventoy-UI / Disk Manager) が利用するデータ置き場も、すべて `~/workspace` 配下に統一しました。
- 既存環境の `/opt` に残っているデータは新置き場へ自動移行し、旧パスは後方互換の検出・移行元としてのみ扱います。

## v4.2.0 の主な変更点

- **Ventoy-UI の Windows11 設定スクリプト (`ventoy-win.sh`) を同梱**しました。外部リポジトリからのダウンロードは行いません。
- 「アプリ/設定」に**セキュリティ**項目を追加しました。SSH (22) の UFW 許可を Tailnet 内限定に変更するボタンと、sshd を停止して SSH を無効化するボタンを備えます。
- 「公開ポート」の LAN 到達性表示を修正しました。UFW の許可元と Tailscale の例外を反映し、「LANから可能」「LAN/WANから可能」「Tailnet経由のみ」「マルチキャストのみ」「LANから不可 (FW)」「特定インターフェース経由のみ」を区別して表示します。スコープ付きアドレス (`lxdbr0` など) も表示します。

## v4.0.0 の主な変更点

- **連携アプリのソースをすべてこのリポジトリに同梱**し、各アプリのリポジトリからの取得を廃止しました (selfcode / Disk Manager / selfEx / VM Manager (noVNC 含む) / Easy LXD / SelfRDP / Ventoy-UI)。
- selfcode / Disk Manager / selfEx / VM Manager / Easy LXD は **右ペインの専用ページに埋め込み表示**します。HTTP / SSE / WebSocket は ubuntu-UI の `/<app>/` プロキシ経由で中継するため、**別の公開ポートは不要**です。
- インストール／アップデートは同梱ソースから行い、各アプリ内の上流リポジトリから取得する更新ボタンは隠しました。
- ubuntu-UI のアップデート (`setup.sh`) 時に、同梱アプリのソースをインストール先へ自動同期します。
- 名称を serv-UI から **ubuntu-UI** に変更しました (リポジトリ: hirogura/ubuntuui)。

## 機能

| 機能 | 説明 |
|------|------|
| ダッシュボード | CPU使用率・温度・メモリ・ディスク使用率・ネットワーク通信量・システム情報（ホスト名/OS/カーネル/稼働時間など）・トッププロセスを表示 |
| サービス管理 | systemdサービスの名前検索、起動・停止・再起動・有効/無効化・ステータス確認（サービス詳細出力も表示） |
| パッケージ管理 | aptアップデート確認・一括更新・個別更新・依存関係の修復・apt/dpkgロック解除・強制一括更新・不要パッケージ削除。更新を「アップデート ターミナル」で実行して進捗を確認することも可能 |
| 公開ポート | TCP/UDPでリッスン中のサービス（ポート番号・プロセス・アドレス）を検出して一覧表示。UFW の許可元と Tailscale の例外を反映した LAN 到達性（LANから可能 / LAN/WANから可能 / Tailnet経由のみ / マルチキャストのみ / LANから不可 (FW) / 特定インターフェース経由のみ）を表示 |
| ターミナル | ブラウザ上のWebターミナル（ユーザーアカウントで `~` に接続）。サーバー側でセッションを保持するため、ブラウザを閉じても実行中の処理は継続し、再接続時に出力を復元。「新規セッション」「接続」「クリア」「セッション終了」を操作可能 |
| Wi-Fi管理 | 周囲のWi-Fiスキャン・接続（パスワード入力）・切断・設定削除（forget）・Wi-Fi機能の有効/無効切替 |
| ディスク情報 | パーティション・マウント・ファイルシステム・使用率の情報表示専用ページ（操作は Disk Manager で実施） |
| Disk Manager | 同梱ソースからオンデマンド導入。パーティションのマウント（一時/永続）・作成・拡張・削除、LVM (VG/LV) の作成・リサイズ・削除。右ペインの専用ページに `/diskmanager/` プロキシ経由で埋め込み表示 |
| GRUB編集 | GRUBエントリーの一覧・削除、ISOループブートエントリーの追加、GRUB設定バックアップのクリーンアップ、次回起動時のみGRUBメニューを表示。ISOは `/iso` 内のものを検索するほか、WebからUbuntu ISO（releases.ubuntu.com）や任意URLのISOをダウンロード（進捗表示・キャンセル対応）可能。EFIブートエントリーの参考表示もあり。「/iso 状態」カードでは /iso パーティションと ISO ファイル、Clonezilla 登録状態を表示し、/iso 未マウント時は同梱スクリプト (ubuntu-resize) でディスク後半への /iso パーティション作成を計画確認・予約・取消できます (再起動時に initramfs が ext4 ルートを縮小して作成) |
| 連携アプリ (selfEx / selfcode / Easy LXD / VM Manager) | 各アプリを同梱ソースからオンデマンド導入。未インストールなら確認ダイアログ後にターミナルでインストール。導入後は右ペインの専用ページに各アプリのプロキシ経由で埋め込み表示 (別ポート不要) |
| リモート操作 | VNCで接続 (noVNC) と、同梱の SelfRDP の IronRDP WASM クライアントによる RDP 接続を内蔵。RDP はこの PC (127.0.0.1:3389) 専用で、ユーザー名・任意パスワード・解像度を指定して接続。表示は「縮小して全体表示」(既定) / 「ウィンドウに合わせる」 / 「原寸大」から選択。方式は自動判定、描画は軽量化固定。接続中は半角/全角・変換・無変換・Ctrl+Alt+Del・Win・Alt+Tab の特殊キーを送信可能。未導入時はターミナルでインストール。VNC は表示サイズ「小/中/大」を切替可能で、RDP サーバー設定なしに利用可能 (VNC サーバーは自動選択・初回のみ apt で導入、パスワードは自動生成して保存。VNC カードは SelfRDP 未導入時も表示されます) |
| バックアップ/復元 | `/iso` 内の Clonezilla Live ISO をループバックブートして無人実行するパーティション単位のバックアップ・復元。ISOのWebダウンロード（進捗・キャンセル対応）にも対応 |
| Timeshift | rsync/btrfs モードでのスナップショット作成・一覧・削除・復元、除外フォルダ設定、cronによるスケジュール設定（頻度・保持数・メール抑止）。インストールもWebから実施可能 |
| アプリ/設定 | 各アプリのインストール、Bing壁紙の自動取得・設定、デスクトップショートカットの作成、Ventoy-UI（Webアプリ）の導入・起動、ノートPCの蓋閉じスリープ抑止の設定、セキュリティ（SSHをTailnet内限定に変更 / SSHを無効化。Ubuntu の `ssh.socket` による socket activation も含めて停止するため、無効化後は 22 番ポートの待受も解除され「公開ポート」の検出に出なくなります） |
| AIブラウザ | OpenCode Desktop の導入 (公式 CLI + Desktop `.deb`、Tailscale Serve の HTTPS:3379 でテールネット内のみ公開) とペアリングリンク・パスワード表示、「noVNC同時表示」(OpenCode + このPCの画面の分割ページ) ・「SelfRDP同時表示」(右ペインにリモート操作タブを表示する分割ページ) ・「最小化で起動する」チェックボックス (GNOME では Shell 拡張機能、KDE では KWin ルールで設定)、「noVNC同時表示」の画面には「半角/全角」ボタンを追加しています |
| スピードテスト | Ookla 公式 Speedtest CLI のインストールと、日本のサーバーでの回線速度計測 (下り/上り・Ping・ジッタ・パケットロス・結果 URL を表示) |
| ubuntu-UI一括管理 | Tailnet内で稼働中のubuntu-UIを自動検出して一覧表示。ピン留めしたサーバー（ホスト名/CPU使用率・温度/メモリ使用率/ディスク使用量）をページ上部に固定表示し、ホスト名クリックで新しいタブで開く。更新間隔と「タブ非表示時に更新停止」をブラウザに保存可能 |
| システム操作 | ubuntu-UIのリフレッシュ（ブラウザ再読み込み）・再起動・アップデート（セルフアップデート）、PC本体の再起動・シャットダウン |

![ロゴ画像](image-ph.png)

左上の ubuntu-UI ロゴをクリックすると、サイドバーをアイコン only 表示に切り替えられます (もう一度クリックで戻ります)。

### バックアップ/復元について

`/iso` に保存した Clonezilla Live ISO を GRUB ループバックブートで起動する無人バックアップ/復元機能です（cloneauto等のインストールは不要）。

- **パーティションのみ対応**（LVMは非対応）
- 事前に**保存用パーティション**を用意し、**`/iso` にマウント**しておく必要があります
- `clonezilla-live-*.iso` を `/iso` 直下に配置しておきます（Web画面からダウンロードすることも可能）
- 実行すると `/etc/grub.d/40_custom` に無人実行用エントリを生成し、`grub-reboot` で次回起動のみ Clonezilla Live を起動して処理を行います（完了後は自動で再起動し、通常起動に戻ります）
- 初回実行時に `GRUB_DEFAULT=saved` へ自動変更されます
- 復元では保存先パーティション内のバックアップイメージを選択できます
- **Secure Boot非対応**のため、無効化しておく必要があります

### Timeshiftについて

システムのスナップショット管理を行います（[Timeshift](https://github.com/linuxmint/timeshift) のWebフロントエンド）。

- **rsync モード**と **btrfs モード**の両方に対応
- スナップショットの作成・一覧・削除・復元、コメントや除外フォルダ（LXDプール / VMイメージ / キャッシュなどのテンプレート付き）の設定が可能
- スケジュールを設定すると cron により自動作成されます（既定は手動作成のみ。頻度・保持数・cronメール送信の有無を設定可能）
- 復元を実行したあとは、手動で再起動してください（自動再起動はしません）
- 初回は「セットアップ」から Timeshift 本体をインストールします

### リモート操作 (SelfRDP 内蔵) について

- 同梱の [SelfRDP](selfrdp/) ソースの IronRDP (Rust → WebAssembly) クライアントと Devolutions Gateway を `~/workspace/selfrdp/selfrdp-main` に導入します。インストールは [install-selfrdp-ubuntu.sh](install-selfrdp-ubuntu.sh) が同梱ソースから行い、未導入時に画面の「インストール」ボタンからターミナルで実行されます。Gateway 本体のバイナリのみ公式リリースから取得します。
- 接続先は **この PC の 127.0.0.1:3389 固定**です。ホスト名や接続方式は UI に出しません (方式は自動判定、描画は軽量化固定)。表示サイズは「縮小して全体表示」(既定・比率維持で拡大なし) / 「ウィンドウに合わせる」 / 「原寸大」から選べます。解像度・表示サイズの選択はブラウザ内に保持されます。
- ユーザー名とパスワードはこの PC のログイン情報 (KRDP の認証) です。パスワード欄は任意ですが、KRDP が認証を要求する環境では正しいパスワードが必要です。誤ると `disconnect provider ultimatum` (認証失敗) で切断されます。
- 「パスワードを保存」をチェックすると、**認証成功後だけ**ブラウザの localStorage に保持します。git リポジトリやサーバー上のファイルには保存しないため `git push` 対象外です (チェックを外して接続すると保存分は削除されます)。
- **Tailscale Serve の公開ポートは増やしません**。WASM アセットは ubuntu-UI の `/api/remotedesktop/assets/` から、Gateway への RDCleanPath WebSocket は `/ws/remotedesktop/jet` から中継するため、ブラウザは ubuntu-UI と同じ 3355 番だけを見ます。SelfRDP 単体の既定ポート 3375 とも衝突しません。
- SelfRDP 本体は Gateway `:7171` と制御 API `:7172` のループバックだけで動きます。
- RDP サーバー (GNOME の「リモートデスクトップ」= KRDP など) がこの PC で待受していないと接続できません。
- **VNCで接続**: RDP サーバーなしでこの PC を操作できます。VNC サーバー (127.0.0.1:5910) はセッションと導入状況から自動選択します (Wayland: TigerVNC `w0vncserver` / GNOME リモートデスクトップの VNC / 同梱のポータルブリッジ (`portalvnc.py`) / KRfb、X11: TigerVNC `x0vncserver`・`x0tigervncserver`)。無い場合は初回接続時に apt で導入し、ユーザーサービスとして起動します。表示は「小 (既定) / 中 / 大」から切り替えられます (選択はブラウザ内保持)。
- VNC パスワードは自動生成してサーバー側 (`~/.config/ubuntuui-novnc/`、0600) に保存し、接続時に自動入力します。Wayland の画面共有の許可ダイアログが出る方式では初回のみ実機 (または SelfRDP) で許可が必要ですが、許可は記憶されるため PC 再起動後もダイアログなしで接続できます (restore token を保持。TigerVNC w0 では token 形式の不一致対策で PermissionStore への別名キー複製も行います)。X11 セッションや GNOME リモートデスクトップの VNC (パスワード認証) では許可ダイアログ自体が出ません。
- VNC も **Tailscale Serve の公開ポートは増やしません**。noVNC 資産は `/novnc-desktop/` から、WebSocket は `/novnc-desktop/websockify` から同一オリジンで中継するため、ブラウザは ubuntu-UI と同じ 3355 番だけを見ます。なお TigerVNC 方式以外の VNC サーバー (KRfb / GNOME) はループバック以外にも待受する場合がありますが、パスワード認証必須 (自動生成) です。
- 「AIブラウザ」の「OpenCode Desktop」カードの「noVNC同時表示」では OpenCode (左) + このPCの画面 (右・noVNC) の分割ページ (`static/novnc-screen.html`) を、「SelfRDP同時表示」では右ペインを「リモート操作」タブだけを表示する埋め込みモードにした分割ページ (`static/selfrdp-screen.html`、`?view=remotedesktop`) を、それぞれ別タブで開きます。

### アプリ/設定について

デスクトップ利用向けの便利機能をまとめたページです。

- **アプリのインストール**: Google Chrome / Microsoft Edge / Thunderbird / LibreOffice / VLC / SSH / BingWall から選択してターミナルでインストール（Chrome / Edge は公式 .deb を取得するため時間がかかる場合があります）
- **Bing壁紙**: cron + 軽量スクリプトで毎日 07:30 とPC起動時に、その日の Bing 画像（UHD対応）を1日1回取得して GNOME の壁紙に設定。有効/無効切替と「今すぐ取得」に対応
- **デスクトップショートカット**: Chrome / Edge / Thunderbird 等の `.desktop` ファイルをデスクトップにコピー
- **Ventoy-UI**: 同梱ソース (`ventoyui/`) を systemd サービスとして導入・起動し、ブラウザから Ventoy USB を作成
- **設定**: systemd-logind の蓋閉じ動作を `ignore` に設定し、デスクトップ環境なしで運用するノートPCが画面を閉じてもスリープしないようにできます

### 同梱アプリ

| アプリ | 同梱ソース | インストール先 | 内蔵ポート | 表示 |
|--------|-----------|---------------|-----------|------|
| selfcode | `selfcode/` | `~/workspace/selfcode/selfcode-main` | 3339 | 右ペイン (`/selfcode/` プロキシ) |
| Disk Manager | `diskmanager/` | `~/workspace/diskmanager/diskmanager-main` | 3361 | 右ペイン (`/diskmanager/` プロキシ) |
| selfEx | `selfex/` | `~/workspace/selfex/selfex-main` | 3362 | 右ペイン (`/selfex/` プロキシ) |
| VM Manager | `vmmanager/` | `~/workspace/vmmanager/vmmanager-main` | 8090 | 右ペイン (`/vmmanager/` プロキシ、noVNC 同梱) |
| Easy LXD | `easylxd/` | `~/workspace/easylxd/easylxd-main` | 3329 | 右ペイン (`/easylxd/` プロキシ) |
| SelfRDP | `selfrdp/` | `~/workspace/selfrdp/selfrdp-main` | 7171 / 7172 (ループバックのみ) | 「リモート操作」タブに内蔵 |
| Ventoy-UI | `ventoyui/` | `~/workspace/ventoyui/ventoyui-main` | 3363 | 別タブ (Tailscale Serve) |

データ置き場もすべて `~/workspace` 配下に統一しています。

| 用途 | 置き場 |
|------|--------|
| ubuntu-UI の個人情報データ (fleet pins など) | `~/workspace/ubuntuui/ubuntuui-data/` |
| selfcode の設定・メモ・beacon データ | `~/workspace/selfcode/data/` |
| LXD 共有データ (コンテナへマウント) | `~/workspace/lxd-data/` |
| LXD ストレージプール | `~/workspace/easylxd/lxd-pool/` (既存環境は旧 `/opt/lxd-pool` を LXD が参照し続けるため、互換パスとして配置) |
| libvirt の default プール | `~/workspace/vmmanager/vm/` |
| SelfRDP の接続先プロファイル | `~/workspace/selfrdp/selfrdp-data/` |
| Ventoy ダウンロード先 | `~/workspace/ventoyui/ventoy/` |

同梱スクリプト置き場 (`iso-tools/`):

| スクリプト | 内容 |
|-----------|------|
| `iso-tools/ubuntu-resize/` | ディスク後半に /iso パーティションを作成する予約スクリプト一式 (initramfs フック込み)。GRUB編集の「/iso 状態」カードから実行 |

旧インストール先 (`/opt/lxd-data/selfcode` / `/opt/diskmanager` / `/opt/selfex` / `/opt/vm-manage` / `/opt/easy-lxd` / `/opt/selfrdp` / `/opt/ventoy-ui`) もインストール済みとして扱い、旧データがある環境では自動的に新置き場へ移行します。

**更新の流れ**: このリポジトリのソースを修正してコミット → 各環境で `git pull` → `sudo bash setup.sh` (または UI のセルフアップデート) を実行すると、同梱ソースがインストール先へ自動同期され、各サービスが再起動します。個別に反映したい場合は各タブの「アップデート」ボタン (`sync-*.sh`) を使ってください。`node_modules` / `venv` / `logs` / 生成された設定・シークレットは保持され、外部リポジトリへの取得は行いません。

各アプリ本体にあった上流リポジトリから最新版を取得する更新ボタンは、ubuntu-UI 側のボタンと競合しないようプロキシ配信時に非表示にしています。

## インストール

### 前提条件

- Ubuntu Server (20.04+)
- Tailscale がインストール・接続済み

```bash
# Tailscale インストール (未インストールの場合)
curl -fsSL https://tailscale.com/install.sh | sh

# Tailscale 接続
tailscale up
```

`setup.sh` が Python 3 / venv / git / NetworkManager / iw / wpasupplicant などの依存パッケージも自動でインストールします。

### Ubuntu Server インストール直後なら下記で一気に（推奨）

`ubsv.sh` を一時ファイルにダウンロードして実行します。実行後に一時ファイルを削除するので、作業ディレクトリに古いスクリプトは残りません (cachy-UI と同じ方式)。

```bash
curl -fsSL -o /tmp/ubuntuui-install.sh https://raw.githubusercontent.com/hirogura/ubuntuui/main/ubsv.sh
bash /tmp/ubuntuui-install.sh
rm -f /tmp/ubuntuui-install.sh
```

`ubsv.sh` は以下を自動で実行します:

1. タイムゾーンを JST (`Asia/Tokyo`) に設定
2. `apt update` / `apt upgrade` でパッケージを最新化（keyboard-configuration等のdebconf質問は自動回答でスキップ）
3. Tailscale のインストール
4. Tailscale 接続（authkey があれば入力して自動接続、なければブラウザ認証。authkey失敗時は再試行/ブラウザ認証を選択可）
5. git インストールと、ubuntu-UIリポジトリのクローン
6. `setup.sh` による ubuntu-UI のインストール

### 自動インストール (通常)

```bash
git clone https://github.com/hirogura/ubuntuui.git
cd ubuntuui
sudo bash setup.sh
```

オプション:

```bash
sudo bash setup.sh --branch test    # 指定ブランチからインストール (デフォルト: main)
sudo bash setup.sh --no-restart     # デプロイのみ行い、再起動は手動で実施
```

スクリプトは以下を自動で実行します:

1. 依存パッケージ（Python 3 / venv / git / NetworkManager / iw / wpasupplicant）のインストール
2. sudoers の設定 (systemctl / apt / dpkg / reboot / poweroff / nmcli / iw 等のコマンドを主ユーザーがパスワードなしで実行可能にする。専用ユーザーは作成しない)
3. GitHub からリポジトリを取得して `~/workspace/ubuntuui/ubuntuui-main` にデプロイ（既存環境は `git reset --hard` で更新）
4. Python 仮想環境の作成と依存パッケージのインストール
5. systemd サービス (`ubuntuui.service`) の作成・起動
6. 同梱アプリのソースをインストール先へ同期 (インストール済みのものだけ)
7. `tailscale serve` の設定 (HTTPS:3355)

### アクセス

Tailscale ネットワーク内のブラウザから:

```
https://YOUR-TAILSCALE-HOSTNAME:3355
```

※LANからはアクセス不可。Tailscale内からのみアクセス可能。

## アンインストール

```bash
git clone https://github.com/hirogura/ubuntuui.git
cd ubuntuui
sudo bash uninstall.sh
```

以下のものが削除されます:

- systemd サービス (ubuntuui.service)
- sudoers 設定 (プライマリユーザー用の `/etc/sudoers.d/<user>-nopasswd`)
- アプリケーション (`~/workspace/ubuntuui/ubuntuui-main` と旧 `/opt/ubuntuui`)
- Tailscale serve 設定 (HTTPS:3355)

専用の `ubuntuui` ユーザーは作成しないため、アンインストール時に削除されるユーザーはありません。

## サービス管理

```bash
# ステータス
systemctl status ubuntuui

# 再起動
sudo systemctl restart ubuntuui

# ログ
journalctl -u ubuntuui -f

# 停止
sudo systemctl stop ubuntuui
```

## セキュリティ

- ポート3355は**Tailscale内のみ**で公開
- LANからはアクセス不可 (`tailscale serve` が外部リクエストを拒否)
- 専用ユーザーは作成せず、プライマリユーザーの sudoers 設定でコマンドを制御
- ターミナルは `setpriv` で主ユーザーに切り替えて実行（Webサービス自体は Tailscale serve 経由でのみ公開）
- なお、セットアップ時に対象サーバーの管理を容易にするため、UID 1000 の主ユーザーにはパスワードなし sudo が設定されます（不要な場合は `/etc/sudoers.d/<ユーザー>-nopasswd` を削除してください）

## アーキテクチャ

```
[ブラウザ (Tailscale内)]
    │
    ▼ HTTPS:3355
[Tailscale Serve] ← TLS終端
    │
    ▼ HTTP:127.0.0.1:3355
[FastAPI (ubuntu-UI)]
    │
    ├── psutil (システム情報)
    ├── systemctl (サービス管理)
    ├── apt / dpkg (パッケージ管理・ロック解除)
    ├── ss / lsof (リッスンポート検出)
    ├── NetworkManager / iw / wpa_cli (Wi-Fi管理)
    ├── lsblk / mount / LVM (ディスク情報。操作は Disk Manager 連携)
    ├── grub関連ファイル / wget (GRUB編集・ISOダウンロード)
    ├── Clonezilla Live ISO ループバックブート (バックアップ/復元)
    ├── Timeshift (スナップショット / cronスケジュール)
    ├── apt / gio / cron / systemd-logind (アプリ・壁紙・蓋閉じ設定)
    ├── Tailscale API (ubuntu-UI一括管理)
    ├── WebSocket + PTY (永続ターミナルセッション)
    ├── /selfcode/       → selfcode (同梱、HTTP/WebSocket 中継)
    ├── /diskmanager/    → Disk Manager (同梱、HTTP/SSE 中継)
    ├── /selfex/         → selfEx (同梱、HTTP/WebSocket 中継)
    ├── /vmmanager/      → VM Manager + noVNC (同梱、SSH WS/websockify 中継)
    ├── /easylxd/        → Easy LXD (同梱、HTTP/SSE/WebSocket 中継)
    ├── リモート操作     → SelfRDP (同梱、WASM 配信 / Gateway WebSocket 中継)
    └── VNCで接続        → VNC サーバー (127.0.0.1:5910、方式自動選択) / noVNC + WebSocket 中継
                          ※ どれも追加の公開ポートは不要

[別サービス・Tailscale Serve 経由]
    └── Ventoy-UI :3363  (同梱ソースから導入、別タブで開く)
```

## 開発

```bash
git clone https://github.com/hirogura/ubuntuui.git
cd ubuntuui
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn main:app --host 127.0.0.1 --port 3355 --reload
```

ブラウザで `http://127.0.0.1:3355` を開きます（開発時は root または sudoers 設定済みユーザーで起動してください）。

## License

[MIT](LICENSE)
