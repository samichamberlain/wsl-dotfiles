if status is-interactive
    set -g theme_display_git_default_branch yes
    set -g theme_title_display_process yes
    set -g theme_title_display_path no
    set -g theme_title_use_abbreviated_path no
    set -g theme_date_format "+%d/%m/%y %H:%M"
    set -g theme_display_user yes
    set -g theme_display_hostname yes
    set -g fish_prompt_pwd_dir_length 6
    set -g theme_display_jobs_verbose yes
end

# set explorer fn for quick access to windows file explorer
function explorer
	/mnt/c/Windows/explorer.exe $argv
end

# Quick nvim access to fish config
function cfg 
	nvim ~/.config/fish/config.fish
	source ~/.config/fish/config.fish
end

function install-deps
  sudo apt install $(cat ~/.local/share/chezmoi/pkglist)
end

fish_add_path -g "/mnt/c/Users/sami.chamberlain/AppData/Local/Programs/Microsoft VS Code/bin"

# get rid of git theme (slow redraw)
set -g theme_vcs_ignore_paths /
set -g theme_display_git no

# podman variables
set -gx CONTAINER_HOST "unix:///mnt/wsl/podman-sockets/podman-machine-default/podman-root.sock"
set -gx DOCKER_HOST "$CONTAINER_HOST"
