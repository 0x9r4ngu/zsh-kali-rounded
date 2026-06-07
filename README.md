# zsh-kali-rounded

A clean **Kali-style rounded zsh prompt** plus a minimal **fastfetch** welcome banner.
Designed to be readable on **light terminal backgrounds** (dark, low-noise colors — no Nerd Font required).

```
╭──(user@host)-[/full/path] on main
╰─➤
```

## Features

- Two-line rounded frame (`╭──` … `╰─➤`)
- Full working-directory path
- Git branch indicator (via `vcs_info`, shown only inside a repo)
- Turns red automatically when you're **root**
- **No Nerd Font needed** — pure Unicode box-drawing + a `➤` arrow
- Color palette tuned for **light** terminals (easy to retune for dark — see below)
- Optional fastfetch banner that runs once per new terminal

## Color palette (256-color)

| Element              | Color        | Code |
|----------------------|--------------|------|
| frame + `➤` arrow    | dark red     | 88 (root: 160) |
| `user@host`          | dark blue    | 25 |
| path                 | dark gray    | 238 |
| git branch           | dark orange  | 130 |

Editing colors: change the numbers in `kali-rounded.zsh-theme`. For a **dark**
background, bump them brighter — e.g. frame `76` (green) or `39` (blue), path `255`.

## Install

### With oh-my-zsh
```sh
git clone https://github.com/0x9r4ngu/zsh-kali-rounded.git
cp zsh-kali-rounded/kali-rounded.zsh-theme "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/"
# then in ~/.zshrc:
ZSH_THEME="kali-rounded"
```

### Without a framework
```sh
echo 'source /path/to/kali-rounded.zsh-theme' >> ~/.zshrc
```

### One-shot installer
```sh
./install.sh
```

## fastfetch banner (optional)

Copy the minimal config and have it greet you on each new terminal:

```sh
mkdir -p ~/.config/fastfetch
cp fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

Add to `~/.zshrc` (runs once per terminal, stays quiet in nested shells):

```sh
if [[ -o interactive && -z $FASTFETCH_SHOWN ]] && command -v fastfetch &>/dev/null; then
  export FASTFETCH_SHOWN=1
  fastfetch
fi
```

`zshrc.example` is a full reference `~/.zshrc` wiring everything together
(oh-my-zsh, plugins, modern CLI aliases, fastfetch, this theme).

## License

MIT — see [LICENSE](LICENSE).
