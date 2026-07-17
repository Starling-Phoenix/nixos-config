{
  programs.bash = {
    enable = true;
    bashrcExtra = ''
      # Aliases
      alias ls='ls --color=auto'
      alias ll='ls -la'
      alias la='ls -A'
      alias l='ls -CF'
      alias gs='git status'
      alias gp='git push'
      alias gc='git commit'
      alias ga='git add'
      alias gd='git diff'
      alias gl='git log --oneline --graph'
      alias grep='grep --color=auto'

      # Use vi mode
      set -o vi
    '';
  };
}
