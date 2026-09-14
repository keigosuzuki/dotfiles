# dotfiles for Ubuntu
これはUbuntu環境の設定ファイルを管理するためのリポジトリです．

## TL;DR
このリポジトリは以下の設定を管理します．

- **シェル (Bash/Zsh):** `.bashrc`, `.zshrc` - Neovim, TeX LiveのPATH設定，エイリアスなど
- **Tmux:** `.tmux.conf` - マウス操作有効化，ペイン管理のキーバインド
- **Neovim:** `nvim/` - Packerによるプラグイン管理 (`lualine`, `onenord`, `nvim-cmp`, `lspconfig` など)
- **LaTeX:** `.latexmkrc`, `templates/` - `latexmk`の設定とテンプレートファイル

## セットアップ手順
新しいUbuntu PCにこの設定を適用するための手順です．

### 1. 必要なソフトウェアのインストール
以下のソフトウェアを事前にインストールしておく必要があります．

```bash
sudo apt update
sudo apt install -y git zsh tmux build-essential
```

#### Neovimのインストール
[NeovimのGitHubリリースページ](https://github.com/neovim/neovim/releases)から最新版の`nvim-linux64.tar.gz`をダウンロードして手動でインストールします．
**このリポジトリの設定では，Neovimの実行ファイルは`/opt/nvim/nvim`に配置されることを想定しています．**

```bash
# 最新の安定版(stable)のURLを確認してダウンロードします．
curl -LO https://github.com/neovim/neovim/releases/download/stable/nvim-linux64.tar.gz

# /opt に展開します．展開後，`nvim-linux64`というディレクトリが作成されます．
sudo tar -C /opt -xzf nvim-linux64.tar.gz

# 作成された `/opt/nvim-linux64` ディレクトリを `/opt/nvim` にリネームします．
sudo mv /opt/nvim-linux64 /opt/nvim

# Neovimの実行ファイル (`/opt/nvim/bin/nvim`) を，この設定ファイルで想定されているパス
# (`/opt/nvim/nvim`) へ移動します．
sudo mv /opt/nvim/bin/nvim /opt/nvim/nvim

# 不要になったtarボールと空になったbinディレクトリを削除します．
rm nvim-linux64.tar.gz
sudo rm -r /opt/nvim/bin
```

#### TeX Liveのインストール
[TeX Liveのウェブサイト](https://www.tug.org/texlive/)からインストーラーをダウンロードしてインストールします．

```bash
# install-tl-unx.tar.gz をダウンロードして展開
# ./install-tl
```
インストール後，`.bashrc`や`.zshrc`に記述されたPATHが正しいか確認してください．

### 2. リポジトリのクローン
このリポジトリは，`~/Documents/Repositories/dotfiles` にクローンされていることを想定しています．

```bash
git clone https://github.com/keigosuzuki/dotfiles.git ~/Documents/Repositories/dotfiles
```

### 3. シンボリックリンクの作成
セットアップスクリプトを実行して，設定ファイルへのシンボリックリンクを作成します．

```bash
cd ~/dotfiles
./run.sh
```

これにより，ホームディレクトリ下の設定ファイルがリポジトリ内のファイルにリンクされます．

### 4. Tmux Plugin Manager (TPM) のインストール
TPM (Tmux Plugin Manager) を使用して，Tmuxのプラグインを管理します．

#### TPMのインストール

以下のコマンドを実行してTPMをクローンします．

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

#### Tmuxプラグインのインストール

Tmuxを起動し，`prefix + I` (通常 `Ctrl+b I`) を押してプラグインをインストールします．
インストールされるプラグインは`.tmux.conf`に記述されています．

### 5. Neovimプラグインのインストール
Neovimを起動し，Packerでプラグインをインストールします．

```
nvim
```

初回起動時にプラグインが自動でインストールされます．もしインストールされない場合は，Neovim内で `:PackerSync` を実行してください．
