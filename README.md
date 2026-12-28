# tamizrj dotfiles

Unix config files, managed via GNU Stow with `common`, `mac`, and `mint` packages.

## setup
- install [homebrew](https://brew.sh)
- from `~/.dotfiles`:
```sh
brew bundle --file Brewfile
brew bundle --file mac/Brewfile   # or mint/Brewfile
stow common mac                   # or stow common mint
```

## further setup
- add homebrew bash (or fish) to `/etc/shells` and `chsh -s <path>`
  - on macOS, ensure `~/.bash_profile` sources `~/.bashrc` if using bash
- restore or generate `~/.ssh/id_ed25519` (`chmod 600`), add `.pub` to GitHub & CSE GitLab
- create `~/.config/git/.global_gitignore` (e.g. `.DS_Store`)
- create `~/.localrc` if needed for machine-local env vars (e.g. `JAVA_HOME`)
- install node via `fnm`: `fnm install --lts`
- sign in / sync: Bitwarden, Vivaldi, Google Drive, `gh auth login`
- macOS only:
  - grant Karabiner-Elements *Input Monitoring* / driver permissions in System Settings
  - install non-Brewfile apps (App Store / manual: Safari extensions, MATLAB, Steam, etc.)
- Linux Mint only:
  - install `xclip` or `wl-clipboard` for clipboard aliases/abbrs

## roadmap
- [x] fish prompt showing git modification
- [x] fish aliases
    - mygpp, cse for ssh (or alias in .ssh/config?)
- [x] clean up bashrc
- [x] switch macos to bash as login shell, get rid of zsh stuff
    - "zsh stuff" is omz and p10k
- [ ] dotsync fish function
    - basically git pull, maybe abort on merge commit
    - ff-only ?
