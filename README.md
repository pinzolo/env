# env

macOS (Apple Silicon) 用の個人設定ファイル（dotfiles）です。実体をこのリポジトリに置き、ホームディレクトリからシンボリックリンクで参照します。

## セットアップ

1. リポジトリを取得する

   ```sh
   git clone https://github.com/pinzolo/env.git ~/Repos/github.com/pinzolo/env
   cd ~/Repos/github.com/pinzolo/env
   ```

2. [Homebrew](https://brew.sh/ja/) を入れ、必要なツールとアプリを一括で入れる

   ```sh
   brew bundle
   ```

3. リンクを作る

   ```sh
   make deploy
   ```

`make deploy` は何度実行しても構いません。正しいリンクはそのまま残します。

> [!WARNING]
> リンクを作る場所に別のファイルやリンクがあると、**バックアップせずに削除**して置き換えます。ディレクトリの実体がある場合は、削除せずエラーで止まります。

リンクはリポジトリの絶対パスを指します。リポジトリを移動したら、`make deploy` を再実行してください。

## 構成

| リポジトリ | リンクを作る場所 | 内容 |
|---|---|---|
| `zsh/zshenv` | `~/.zshenv` | XDG の各ディレクトリと `ZDOTDIR` の設定 |
| `zsh/zshrc` | `~/.config/zsh/.zshrc` | zsh の設定の入口。詳細は [zsh/README.md](zsh/README.md) |
| `zsh/zprofile` | `~/.config/zsh/.zprofile` | zsh のログイン時の設定 |
| `git/` | `~/.config/git` | Git のユーザー情報、エイリアス、共通の ignore と attributes |
| `karabiner/` | `~/.config/karabiner` | Karabiner-Elements のキー変更（Caps Lock → Control、左右 Command → 英数 / かな など） |
| `mise/` | `~/.config/mise` | mise で入れる node、pnpm、ruby のバージョン |
| `nvim/` | `~/.config/nvim` | Neovim の基本設定。プラグインは標準の `vim.pack` で管理 |
| `peco/` | `~/.config/peco` | peco のキー割り当て |
| `tigrc` | `~/.tigrc` | tig の表示と、rebase / fixup / ブランチ作成のキー割り当て |
| `tmux.conf` | `~/.tmux.conf` | tmux の設定。プレフィックスは `Ctrl-T` |
| `ideavimrc` | `~/.ideavimrc` | IdeaVim（JetBrains IDE の Vim プラグイン）の設定 |
| `masqconfig` | `~/.masqconfig` | 環境変数 `MASQ_DOMAINS` の設定 |

リンクしないファイル:

| ファイル | 内容 |
|---|---|
| `Makefile` / `deploy.sh` | リンクの作成 |
| `Brewfile` | どの Mac にも Homebrew で入れるツールとアプリの一覧。手で編集する（`brew bundle dump` で上書きすると、この一覧から外したものも戻る） |

## 設定を変えるとき

- リンク済みのファイルは、リポジトリ側を編集すればそのまま反映される（zsh は `reload`、tmux はプレフィックス + `r` で読み込み直す）
- 新しい設定ファイルを増やすときは、`deploy.sh` の一覧に追加して `make deploy` を実行する
- トークンなどの秘密情報はコミットせず、`~/.config/zsh/secrets.zsh` に書く

## 注意点

- `git/config` には、ユーザー名、メールアドレス、`/Users/pinzolo` で始まる絶対パスが含まれる。別のユーザーで使うときは書き換える
- `git/config` で GitHub の HTTPS の URL を SSH に置き換えているため、リンク後は GitHub への接続に SSH 鍵が必要
- `tmux.conf` は `reattach-to-user-namespace` を使うため、別途インストールが必要
