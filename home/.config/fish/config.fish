source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
mise activate fish | source


# Added by Antigravity CLI installer
set -gx PATH "/home/suyash/.local/bin" $PATH



# Local vLLM stack shortcuts
alias aider-local "/home/suyash/AI/scripts/run_aider_vllm.sh"
alias model-switch "/home/suyash/AI/scripts/switch_model.sh"

# Cap ninja/nvcc compilation parallelism to avoid OOM
set -gx MAX_JOBS 2
set -gx FLASHINFER_MAX_JOBS 2

