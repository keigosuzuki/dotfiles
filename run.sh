DOTFILES_DIR=`pwd`
ln -fs "$DOTFILES_DIR/.bash_profile" ~/.bash_profile
ln -fs "$DOTFILES_DIR/.bashrc" ~/.bashrc
ln -fs "$DOTFILES_DIR/.latexmkrc" ~/.latexmkrc
ln -fs "$DOTFILES_DIR/.tmux.conf" ~/.tmux.conf
ln -fs "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -nfs "$DOTFILES_DIR/nvim" ~/.config/nvim
ln -nfs "$DOTFILES_DIR/templates" ~/Templates
