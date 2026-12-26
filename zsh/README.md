# zsh の設定

`zshrc` が入口で、機能ごとの設定をこのディレクトリから読み込みます。

| ファイル | 内容 |
|---|---|
| `zshrc` | 履歴、オプション、環境変数、mise / direnv / SDKMAN、各ファイルの読み込み |
| `zprofile` | ログイン時の設定（Homebrew の環境変数、JetBrains Toolbox の `PATH`） |
| `completion.zsh` | 補完 |
| `prompt.zsh` | プロンプト |
| `aliases.zsh` | エイリアス |
| `peco.zsh` | peco を使った選択と検索 |

## キー割り当て

emacs モード（`bindkey -e`）が基本です。

| キー | 動作 |
|---|---|
| `Ctrl-P` / `Ctrl-N` | 入力済みの文字で始まる履歴を前方 / 後方に検索 |
| `Ctrl-R` | 履歴を peco で検索し、選んだものを入力欄に入れる（実行はしない） |
| `Ctrl-S` | ghq のリポジトリを peco で選んで移動 |

## プロンプト

左に `ユーザー@ホスト [ブランチ] %`、右に現在のディレクトリを表示します。直前のコマンドが失敗すると `%` が赤になります。

ブランチ名の色は作業ツリーの状態を表します。

| 色 | 状態 |
|---|---|
| 緑 | 変更なし |
| 黄 | 未追跡ファイルのみ |
| 赤 | 変更あり（ステージ済みを含む）、または状態を取得できない |

## エイリアス

| 名前 | 動作 |
|---|---|
| `ls` / `ll` | 色付きの一覧 / 隠しファイルを含む詳細一覧 |
| `vi` / `vim` | `nvim` を起動（macOS のみ） |
| `psa` | `ps axu` |
| `mkdir` | 親ディレクトリも作成（`mkdir -p`） |
| `gd` | 移動履歴を番号付きで表示し、選んだ番号に移動 |
| `bd` | 1 つ前のディレクトリに戻る（`popd`） |
| `reload` | シェルを起動し直して設定を反映（`exec zsh`） |
| `clip_timestamp` | 現在日時を `YYYYMMDDhhmmss`（24 時間表記）でクリップボードにコピー |

### peco で選ぶグローバルエイリアス

コマンドの途中に書くと peco が開き、選んだ値に置き換わります。

| 名前 | 選ぶもの | 例 |
|---|---|---|
| `GB` | ローカルブランチ | `git switch GB` |
| `GF` | git 管理下のファイル | `vim GF` |
| `GS` | `git status` に出るファイル | `git add GS` |
| `GL` | コミット（ハッシュになる） | `git show GL` |
| `S` | ghq の全リポジトリ | `cd S` |
| `SS` | ghq の pinzolo のリポジトリ | `cd SS` |
| `LS` | 現在のディレクトリのファイル（隠しファイルを含む） | `vim LS` |

これらの名前は単独の単語として書くと、引数の位置でも展開されます。文字どおり使うときは `'S'` のように引用符で囲みます。

## 補完

- 入力どおりに一致しなければ、大文字と小文字を区別せずに探す
- Tab を何度か押すと、矢印キーで候補を選べる
- 候補をファイルの種類で色分けし、種類別に見出しを付けて表示
- `zsh-completions` の補完定義を利用

## ディレクトリ移動

- ディレクトリ名だけで移動できる（`auto_cd`）
- 移動履歴を自動で積み、重複は除く（`auto_pushd`、`pushd_ignore_dups`）
- 移動すると自動で `ls` を実行する（`chpwd`）

## 履歴

- `$ZDOTDIR/.zsh_history` に最大 100 万件を保存し、開いているシェル間で共有
- 重複した古い履歴は保存しない
- 先頭に空白を付けたコマンドと `history` コマンドは記録しない
- `!!` などの履歴展開は、すぐ実行せず展開結果を入力欄に表示

## その他の動作

- コマンド名の打ち間違いを確認する（`correct`）
- `Ctrl-D` でシェルを終了しない（`ignoreeof`）
- `TERM` が `screen` のとき、ウィンドウ名に実行中のコマンドかディレクトリ名を表示

## 環境変数と外部ツール

- `EDITOR` は `nvim`、`CC` は `cc`
- `GOPATH` は `~/go`、`GOBIN` は `~/go/bin`
- `PATH` に Homebrew、`~/.local/bin`、`GOBIN` を追加
- mise、direnv、SDKMAN（あれば）を有効化

## セットアップ

`zshrc` は `ZDOTDIR` が設定されている前提です。次のファイルはこのリポジトリに含まれないため、別途用意します。

`~/.zshenv`:

```zsh
export XDG_CONFIG_HOME=$HOME/.config
export XDG_CACHE_HOME=$HOME/.cache
export XDG_DATA_HOME=$HOME/.local/share

export ZDOTDIR=$XDG_CONFIG_HOME/zsh
```

リポジトリの直下で `make deploy` を実行すると、`zshrc` と `zprofile` が `~/.config/zsh` にリンクされます（他の設定ファイルも同時にリンクされます）。`*.zsh` は `zshrc` がリンク先のディレクトリから読み込むので、リンクは不要です。

```sh
make deploy
```

トークンなどの秘密情報は `$ZDOTDIR/secrets.zsh` に書きます。あれば自動で読み込みます。コミットしないよう、リポジトリの外に置き、`chmod 600` にしておきます。

必要なもの: `git`、`peco`、`ghq`、`nvim`、`mise`、`direnv`、`zsh-completions`
