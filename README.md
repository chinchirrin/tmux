# Tmux configuration

- Provides `.tmux.conf` file
- Use `bootstrap` script for provisioning `.tmux.conf` file and installing
  `Tmux Plugin Manager (tpm)`

## Notable plugins

### tmux pain control plugin

#### Navigation

prefix + h and prefix + C-h: select pane on the left
prefix + j and prefix + C-j: select pane below the current one
prefix + k and prefix + C-k: select pane above
prefix + l and prefix + C-l: select pane on the right

#### Resizing panes

prefix + shift + h: resize current pane 5 cells to the left
prefix + shift + j: resize 5 cells in the down direction
prefix + shift + k: resize 5 cells in the up direction
prefix + shift + l: resize 5 cells to the right

#### Splitting panes

```
prefix + |: split the current pane into two, left and right.
prefix + -: split the current pane into two, top and bottom.
prefix + \: split current pane full width into two, left and right.
prefix + _: split current pane full height into two, top and bottom.
```

#### Swapping windows

```
prefix + <: moves current window one position to the left
prefix + >: moves current window one position to the right
```

## Useful commands

### Synchronise all panes

#### Force all open panes to use a specific version of Node

Note: to enable tmux command line press: `Ctrl-B :`

1. Enable panes syncing

```tmux
:setw synchronize-panes on
```

2. execute command

```sh
nvm use lts/hydrogen
```

3. Turn synch off

```tmux
setw synchronize-panes off
```

#### Set an env variable in all open panes at once

Useful for fixing a broken environment variable in all panes of a window

```tmux
:setw synchronize-panes on
```

i.e.: fixing the `TERM` env var value

```sh
export TERM=xterm-256color
```

Turn syncing off afterwards

```tmux
:setw synchronize-panes on
```

### Move pane to another window

Move current pane to window with index `2` in the same session

```tmux
move-pane -t :2
```

Move current pane to window with index `2` in session `foo`:

```tmux
move-pane -t foo:2
```

Note: to move a pane other than the current use the `-s <index>` option
