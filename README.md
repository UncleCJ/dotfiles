# dotfiles #

**Just want the Git shortcuts?** Try the [standalone Git alias recipe](recipes/git/README.md).
It works with your existing Git config; no chezmoi setup required.

A macOS-first collection of chezmoi dotfiles. The managed files live in
`home/`. Copy one setting, try one file, or fork the repo. Ubuntu and native
Windows are work in progress; don't deploy the whole tree there.

**Just want the good bits?** Start with [Pick a piece](recipes/README.md).

## Install and preview

Install Git and chezmoi. On macOS: `brew install chezmoi`. On Ubuntu with
Snap: `sudo snap install chezmoi --classic`. On native Windows:
`winget install twpayne.chezmoi`. For Ubuntu under WSL, install and run
chezmoi inside WSL, separately from native Windows.

If you don't already use chezmoi, initialize without `--apply`:

```sh
chezmoi init https://github.com/UncleCJ/dotfiles.git
chezmoi managed
chezmoi diff
```

Already using chezmoi? Keep your existing checkout and copy over the bits
you want. You don't need a second checkout just to borrow an alias.

## Adopt one file without losing existing settings

On macOS or Ubuntu, start with `chezmoi diff ~/.vimrc`. Back up your existing
file if you have one. To keep some settings, run `chezmoi merge ~/.vimrc`
(default: `vimdiff`), or compare the files and use `chezmoi edit ~/.vimrc`.
Save the combined result in the source, not just in the rendered preview
or your home directory. Then check the diff again and apply only that file:

```sh
chezmoi diff ~/.vimrc
chezmoi apply --exclude=scripts ~/.vimrc
```

On native Windows, start by reviewing `chezmoi diff "$HOME/.gitconfig"` in
PowerShell. Before adopting it, check the editor, pager and line-ending
settings. Keep your Git identity and machine-specific overrides in the
included `~/.gitconfig.local`; don't commit credentials or private settings.

## Make it your own and keep getting updates

For changes you want to share across machines, fork the repo and initialize
new machines from your fork. For an existing checkout of this repo, use
`chezmoi git -- remote set-url origin YOUR_FORK_URL` instead of reinitializing.
Commit portable changes in the fork; keep personal overrides local.

On Ubuntu, keep your existing login setup and skip this repo's `.bash_profile`.
On native Windows, use `$PROFILE` in the PowerShell host you use to find your
startup file. Merge in one helper at a time rather than replacing the profile.
In your fork, use `home/.chezmoiignore` to select paths by platform, and `.tmpl`
files when a shared target needs different contents on different platforms.

To sync the fork, run `chezmoi cd`. On your fork's `main` branch with a clean
working tree, run the following (add the remote only the first time):

```sh
git remote add upstream https://github.com/UncleCJ/dotfiles.git
git fetch upstream
git merge --ff upstream/main
```

Resolve any Git conflicts in the source checkout and finish the merge. Then
review `chezmoi diff` and apply only your chosen targets. Push the merged result
with `git push origin main`. On other machines, `chezmoi update --apply=false`
pulls without deploying; preview and apply your chosen files separately.

## Pick a piece

The [recipe catalog](recipes/README.md) has standalone bits you can try
without chezmoi. For managed installs, name the targets on each `apply`.
Remembering your choices per machine is a future step.

One-page cheat sheets, one topic each, are in [cheatsheets/](cheatsheets/README.md).

Short recorded lessons on using these dotfiles are in [showcases/](showcases/README.md):

![The tour: a minute with each part](showcases/00-tour.gif)

This is a dotfiles repo according to [this model](http://blog.smalleycreative.com/tutorials/using-git-and-github-to-manage-your-dotfiles/). 

### What is this repository for? ###

* Storing and managing your home directory application customizations "dotfiles"
* Making dotfiles available for usage on different hosts (easily get your preferred environment on a new computer!)
* Sharing customizations between colleagues
* Pulling in customizations from [the web](https://dotfiles.github.io/)
