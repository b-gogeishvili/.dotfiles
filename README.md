### TODO
- ~~Theme Switching (nord & gruvbox)~~
- ~~Snapshotting~~
- ~~Convenient Docking~~
- Automatic System Configuration

### Zsh startup

On macOS, `.zshrc` uses the Oh My Zsh `nvm` plugin with lazy loading.
Node tooling initializes on the first `node`, `npm`, `npx`, `pnpm`, `yarn`,
`corepack`, or `nvm` command rather than when opening a terminal.
Keep Homebrew initialization in `~/.zprofile`, but only source NVM there
for non-interactive shells to avoid defeating lazy loading.
Oh My Zsh initializes completion; macOS suggestions and highlighting load last.
The terminal emulator supplies `TERM` without a shell override.
