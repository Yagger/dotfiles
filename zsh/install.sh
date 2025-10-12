mkdir -p $HOME/.zsh_plugins
mkdir -p $HOME/.zsh_completions
docker completion zsh > $HOME/.zsh_completions/_docker
cd $HOME/.zsh_plugins
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git
git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git
git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git
git clone --depth=1 https://github.com/marlonrichert/zsh-autocomplete.git
