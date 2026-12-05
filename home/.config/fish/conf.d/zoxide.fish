# zoxide: `z foo` jumps to the most-used folder matching foo (yazi's "z" key uses it too)
if status is-interactive; and type -q zoxide
    zoxide init fish | source
end
