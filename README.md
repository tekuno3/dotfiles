# dotfiles

## Cline

### cline-config

これを`~/.cline`からリンクにする

`ln -f ~/dotfiles/cline/config ~/.cline`

### cline-config-container

Dev Containers向け

ローカルLLM使用時の`localhost`を`host.docker.internal`にするなど

### TODO

- Dev ContainersなどでClineの設定を流用する方法
  1. Dev Containersを使うならLLMやMCPのアクセス先を変えないといけない(localhost -> host.docker.internal ?)
