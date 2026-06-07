# kali-rounded.zsh-theme
# A Kali-style rounded two-line prompt, tuned for LIGHT terminal backgrounds.
#
#   ╭──(user@host)-[/full/path] on <git-branch>
#   ╰─➤
#
# Colors (256-color, dark so they read on a light background):
#   frame + arrow .. dark red    (88, brighter red 160 when root)
#   user@host ...... dark blue   (25)
#   path ........... dark gray   (238)
#   git branch ..... dark orange (130)
#
# Drop this file in $ZSH_CUSTOM/themes/ and set ZSH_THEME="kali-rounded",
# or `source` it from your ~/.zshrc.

setopt prompt_subst

autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats ' %F{242}on%f %F{130}%b%f'
zstyle ':vcs_info:*' enable git
_kr_precmd() { vcs_info }
precmd_functions+=(_kr_precmd)

PROMPT=$'%B%F{%(#.160.88)}╭──(%F{%(#.160.25)}%n@%m%F{%(#.160.88)})-[%F{238}%d%F{%(#.160.88)}]%f${vcs_info_msg_0_}%b\n%B%F{%(#.160.88)}╰─➤%f%b '
RPROMPT=''
