function codex --description 'Use a pane-local app server for interactive Codex in Herdr'
    set -l codex_cmd codex
    if set -q CODEX_CMD[1]; and command -q -- "$CODEX_CMD"
        set codex_cmd "$CODEX_CMD"
    end

    set -l daemon_flag
    if status is-interactive; and test "$HERDR_ENV" = 1
        # The shared server supplies its original pane ID to every Codex hook.
        if not contains -- "$argv[1]" agents app-server archive delete queue remote-control unarchive
            set daemon_flag --no-daemon
            for arg in $argv
                switch "$arg"
                    case --
                        break
                    case --no-daemon --remote '--remote=*' --cloud
                        set -e daemon_flag
                        break
                end
            end
        end
    end
    command "$codex_cmd" $daemon_flag $argv
end
