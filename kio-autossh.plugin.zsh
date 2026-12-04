# -*- zsh -*-

# Make the directory of this file available on fpath so the autoloadable
# functions can be found regardless of how the plugin was loaded
0="${(%):-%N}"
fpath=( "${0:h}" $fpath )

typeset -g KIO_AUTOSSH=${KIO_AUTOSSH:-1}

autoload -Uz add-zsh-hook kio-autossh _kio_autossh_chpwd
add-zsh-hook chpwd _kio_autossh_chpwd

# fire immediately if the shell already starts inside a kio path
_kio_autossh_chpwd
