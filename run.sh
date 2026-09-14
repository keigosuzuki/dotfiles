DOTFILES_DIR=`pwd`
ln -fs "$DOTFILES_DIR/.bashrc" ~/.bashrc
ln -fs "$DOTFILES_DIR/.latexmkrc" ~/.latexmkrc
ln -fs "$DOTFILES_DIR/.p10k.zsh" ~/.p10k.zsh
ln -fs "$DOTFILES_DIR/.tmux.conf" ~/.tmux.conf
ln -fs "$DOTFILES_DIR/.vimrc" ~/.vimrc
ln -fs "$DOTFILES_DIR/.zshenv" ~/.zshenv
ln -fs "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -nfs "$DOTFILES_DIR/nvim" ~/.config/nvim
ln -nfs "$DOTFILES_DIR/templates" ~/Templates
