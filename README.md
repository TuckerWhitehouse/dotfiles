# dotfiles

My Mac setup: apps, CLI tools, shell, git and macOS settings, in one repo.

## Once, on a new Mac

```sh
git clone https://github.com/TuckerWhitehouse/dotfiles.git ~/.dotfiles
~/.dotfiles/script/bootstrap
```

On a brand-new Mac, `git` first offers to install Apple's Command Line Tools;
let it finish, then run the clone again.

Bootstrap asks for your git name and email and which optional topics you want,
links the config files into `~`, then runs `dotfiles`. Afterwards, open a new
terminal window and run `gh auth login`.

## Whenever

```sh
dotfiles
```

Updates Homebrew, installs anything new or missing (and upgrades the rest),
and re-applies the macOS settings. It's safe to run as often as you like: after
you change anything in this repo, or every so often to stay current.

## Changing things

| I want to… | Do this, then run `dotfiles` |
|---|---|
| Add an app or tool | Add a `cask '…'` or `brew '…'` line to a topic's `Brewfile` |
| Add a VS Code extension | Add `vscode '…'` to `vscode/Brewfile` |
| Add a global npm CLI | Add it to the `npm install` line in `node/install.sh` |
| Turn on an optional topic | Add its name to `~/.dotfiles-topics` |
| Change a macOS setting | Edit `macos/set-defaults.sh` |

Deleting a line doesn't uninstall anything. At the end of each run, `dotfiles`
lists what's installed but in no Brewfile, so you can `brew uninstall` it.

## Topics

Each folder is a topic. These are always on: `system`, `terminal`, `git`,
`node`, `docker`, `vscode`, `macos`.

These are opt-in, listed one per line in `~/.dotfiles-topics`:

| Topic | What it adds |
|---|---|
| `mac-mini` | Never sleeps, restarts after power loss, SSH and Tailscale. Run `sudo tailscale up` once after. |
| `games` | Steam (with CrossOver + NotProton for Windows games), Minecraft, GeForce Now, OpenRCT2, and Rosetta |
| `php` | PHP, Composer, Laravel extensions |
| `mysql` | MySQL 8.4, MySQL Workbench |
| `aws` | AWS CLI |
| `java` | Temurin JDK |

## Also handy

- `git refresh`: sync with origin and delete branches that are merged or gone.
- `docker` (and VS Code's container extensions) start colima, the Docker VM,
  when needed. It stops once no containers are running and nothing has used
  `docker` for 15 minutes. On the `mac-mini` it just stays on.
- `script/topics`: print the enabled topics.
- Secrets and machine-only settings go in `~/.localrc`, which isn't in the repo.

<details>
<summary>How topics work</summary>

In each enabled topic folder:

- `*.zsh` files load in every shell (`path.zsh` first, `completion.zsh` last)
- `*.symlink` files link to `~/.name`, and `*.xdg` files to `~/.config/name`
- `Brewfile` runs through `brew bundle`, then `install.sh` runs

</details>

Topic layout from [holman/dotfiles](https://github.com/holman/dotfiles); macOS
settings from [mathiasbynens/dotfiles](https://github.com/mathiasbynens/dotfiles).
