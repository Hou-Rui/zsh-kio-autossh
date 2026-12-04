# kio-autossh

Automatically `ssh` into the remote host when cd'ing into a kio-fuse mounted
SFTP path (e.g. `/run/user/1000/kio-fuse-xxxx/sftp/user@host:22/dir`). The
shell is started in the corresponding remote directory. `ssh` runs as a child
process, so on exit you return to the original shell with its cwd unchanged.
Also fires immediately if the shell already starts inside such a path.

## Layout

```
kio-autossh/
├── kio-autossh            # main command (autoloadable)
├── _kio_autossh_chpwd     # chpwd hook implementation (autoloadable)
├── kio-autossh.plugin.zsh # plugin entry (plugin managers / plain source)
└── README.md
```

## Usage

```zsh
kio-autossh status   # show current state
kio-autossh off      # temporarily disable (same as KIO_AUTOSSH=0)
kio-autossh on       # re-enable
```

## Behavior

- Fires only when the path matches `/run/user/$UID/kio-fuse[.-]*/` and
  `findmnt` confirms the filesystem is kio-fuse.
- Parses `user@host:port` and the remote directory from the path, decoding
  percent-escapes such as `%40`; IPv6 (`[2001:db8::1]:22`) is supported.
- Runs `ssh -t [user@]host [-p port] "cd 'remote dir' …; exec $SHELL -l"`,
  falling back to the remote home directory if it no longer exists.
- `chpwd` only fires on `cd`: exiting the ssh session does not reconnect
  automatically. To reconnect, `cd .` (or leave and re-enter the path).
