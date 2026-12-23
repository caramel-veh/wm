# Disable the default greeting
set -g fish_greeting

# Ensure JetBrainsMono Nerd Font symbols render properly in UTF-8
set -gx LANG en_US.UTF-8

# ------------------------------------------------------------------------------
# Color Palette (Matched to Waybar style.css)
# ------------------------------------------------------------------------------
set -l orange     d87c36   # @highlight
set -l dark9      18181b   # @dark-9 (bg)
set -l dark8      27272a   # @dark-8 (surface)
set -l dark7      3f3f46   # @dark-7 (selection)
set -l dark5      71717a   # @dark-5 (muted/comments)
set -l white      ffffff
set -l red        e35149   # urgent
set -l green      42ff9f   # #media
set -l cyan       75f1fa   # clock today

# ------------------------------------------------------------------------------
# Fish Syntax Highlighting
# ------------------------------------------------------------------------------
set -g fish_color_normal $white
set -g fish_color_command $orange --bold
set -g fish_color_keyword $orange
set -g fish_color_quote $green
set -g fish_color_redirection $cyan
set -g fish_color_end $orange
set -g fish_color_error $red --bold
set -g fish_color_param $white
set -g fish_color_comment $dark5 --italics
set -g fish_color_selection --background=$dark7 $white
set -g fish_color_search_match --background=$dark8 $orange
set -g fish_color_operator $cyan
set -g fish_color_escape $cyan
set -g fish_color_autosuggestion $dark5
set -g fish_color_valid_path --underline
set -g fish_color_cancel $red

# ------------------------------------------------------------------------------
# Completion Pager Colors
# ------------------------------------------------------------------------------
set -g fish_pager_color_prefix $orange --bold --underline
set -g fish_pager_color_completion $white
set -g fish_pager_color_description $dark5
set -g fish_pager_color_progress $dark9 --background=$orange
set -g fish_pager_color_selected_background --background=$dark8
set -g fish_pager_color_selected_prefix $orange --bold
set -g fish_pager_color_selected_completion $white

# ------------------------------------------------------------------------------
# Interactive Setup & Aliases
# ------------------------------------------------------------------------------
if status is-interactive
    # Show fastfetch on new shells
    fastfetch

    # Quick access to the tools referenced in your Waybar config
    alias bt='bluetui'
    alias wifi='nmtui'
    alias sys='btop'
    alias mem='htop'
    alias bar-edit='nano ~/.config/waybar/config.jsonc'
    alias bar-style='nano ~/.config/waybar/style.css'
    alias fish-edit='nano ~/.config/fish/config.fish'
    alias fish-reload='source ~/.config/fish/config.fish'
end

# opencode
fish_add_path /home/caramel/.opencode/bin
