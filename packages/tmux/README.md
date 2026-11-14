# Примеры tmux

tmux не входит в общую установку. В Git хранятся только примеры; рабочие конфиги, локальные launcher и TPM игнорируются.

Из корня репозитория создайте конфиг, если его ещё нет:

```sh
cp -i packages/tmux/examples/tmux.conf.example packages/tmux/.tmux.conf
./bin/dotfiles install --package tmux --dry-run
./bin/dotfiles install --package tmux
tmux new-session -s work
```

Отредактируйте рабочий `.tmux.conf` под себя. Prefix по умолчанию — `Ctrl+b`: затем `c` создаёт окно, `n` переключает окно, `d` отключает клиент, `r` перечитывает конфиг. Подключение: `tmux attach-session -t work`. Для другого prefix добавьте `set -g prefix C-a` и `bind C-a send-prefix`.

Личные дополнения можно хранить в игнорируемом `packages/tmux/.tmux.local.conf`: при явной установке пакета он подключается как `~/.tmux.local.conf`. Цвета общей темы подключаются при наличии.

Для запуска сессии проекта скопируйте пример в локальный launcher:

```sh
mkdir -p packages/shell/.local/bin
cp -i packages/tmux/examples/session.sh.example packages/shell/.local/bin/tmux-project
chmod +x packages/shell/.local/bin/tmux-project
./bin/dotfiles install --package shell
tmux-project work "$HOME/projects/example"
```

Отредактируйте launcher под свои каталоги. Повторный запуск сохраняет сессию и её процессы; внутри tmux переключает клиент. Примеры и эта инструкция не устанавливаются в HOME.

## Необязательные плагины

Конфиг работает без плагинов. Для TPM вручную выполните:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Затем раскомментируйте TPM-строки рабочего конфига, добавьте нужные `@plugin`, перечитайте конфиг и нажмите prefix, затем `I`. Установка dotfiles и тесты плагины не скачивают. TPM находится вне репозитория; каталог plugins внутри локального пакета также игнорируется.
