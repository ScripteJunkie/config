# Zsh Configuration Setup

Clone to `~/.config/zsh/` and create a symlink to `~/.zshrc`, `~/.zprofile`, and `~/.zshenv`:

```bash
ln -s ~/.config/zsh/.zshrc ~/.zshrc
ln -s ~/.config/zsh/.zprofile ~/.zprofile
ln -s ~/.config/zsh/.zshenv ~/.zshenv
```

Install [Oh My Zsh](https://ohmyz.sh/) if you haven't already:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Install the required plugins:

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

Restart your terminal or source your `~/.zshrc` file:

```bash
source ~/.zshrc
```
