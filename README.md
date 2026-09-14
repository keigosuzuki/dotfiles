# dotfiles for macOS
これはIntel macOS環境用の設定ファイルを管理するためのリポジトリです．

## TL;DR
このリポジトリは以下の設定を管理します．

- **シェル (Zsh):** `.zshrc`, `.zshenv`, `.p10k.zsh` - エイリアス，各種PATH設定など
- **Tmux:** `.tmux.conf` - マウス操作有効化，ペイン管理のキーバインド
- **Neovim:** `nvim/` - PackerによるLuaベースのプラグイン管理 (`lualine`, `onenord`, `nvim-cmp`, `lspconfig` など)
- **LaTeX:** `.latexmkrc`, `templates/` - `latexmk`の設定とテンプレートファイル
- **その他:** `.bashrc`, `.vimrc`

## セットアップ手順
新しいIntel macOSのPCにこの設定を適用するための手順です．

### 1. 必須ツールのインストール

#### Homebrewのインストール
macOS用のパッケージマネージャーであるHomebrewをインストールします．ターミナルで以下のコマンドを実行してください．
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### Xcode Command Line Toolsのインストール
コンパイルに必要なツール群をインストールします．
```bash
xcode-select --install
```

### 2. 必要なソフトウェアのインストール
Homebrewを使って，設定で利用する各種ソフトウェアをインストールします．

```bash
brew install git zsh tmux neovim
# Powerlevel10k (Zshテーマ)
brew install romkatv/powerlevel10k/powerlevel10k
```

#### MacTeXのインストール
LaTeX環境を構築するため，[MacTeXの公式サイト](https://www.tug.org/mactex/)から`MacTeX.pkg`をダウンロードし，インストーラーの指示に従ってインストールしてください．これにはTeX Live一式と`latexmk`が含まれています．

### 3. リポジトリのクローン
このリポジトリは，`~/Documents/Repositories/dotfiles` にクローンされていることを想定しています．

```bash
mkdir -p ~/Documents/Repositories
git clone https://github.com/keigosuzuki/dotfiles.git ~/Documents/Repositories/dotfiles
```

### 4. シンボリックリンクの作成
セットアップスクリプトを実行して，設定ファイルへのシンボリックリンクをホームディレクトリ以下に作成します．

```bash
cd ~/Documents/Repositories/dotfiles
./run.sh
```
これにより，ホームディレクトリ下の設定ファイル (`~/.zshrc`など) が，このリポジトリ内のファイルにリンクされます．

### 5. Neovimプラグインのインストール
Neovimを起動し，Packerでプラグインをインストールします．

```
nvim
```
初回起動時にプラグインが自動でインストールされます．もしされない場合は，Neovim内で`:PackerSync`を実行してください．

### 6. Zshのデフォルトシェル化
最後に，デフォルトのログインシェルをZshに変更します．
```bash
chsh -s /bin/zsh
```
PCを再起動するか，ターミナルを再起動すると設定が反映されます．
