# Complete Codex profile names from the profile-v2 files in CODEX_HOME.
#
# Keep this in conf.d rather than completions/codex.fish so regenerating Codex's
# own completion script does not overwrite the local profile discovery layer.
function __codex_profile_names
    set -l codex_home "$CODEX_HOME"
    if test -z "$codex_home"
        set codex_home "$HOME/.codex"
    end

    for file in "$codex_home"/*.config.toml
        test -f "$file"; or continue

        set -l name (string replace -r '\.config\.toml$' '' -- (path basename -- "$file"))
        string match -rq '^[A-Za-z0-9_-]+$' -- "$name"; or continue
        printf '%s\tprofile config\n' "$name"
    end | sort -u
end

function __codex_profile_context
    functions -q __fish_codex_global_optspecs; or return 1

    set -l tokens (commandline -opc)
    set -e tokens[1]
    contains -- -- $tokens; and return 1

    # Fish includes the flag when completing its separate value. argparse
    # needs a value for it, so omit the pending flag before finding the command.
    if contains -- "$tokens[-1]" -p --profile
        set -e tokens[-1]
    end
    argparse -s (__fish_codex_global_optspecs) -- $tokens 2>/dev/null; or return 1
    # Match the profile contexts in Codex's generated Fish completions.
    switch "$argv[1]"
        case exec e
            not __fish_seen_subcommand_from resume fork review help
        case sandbox
            not __fish_seen_subcommand_from uninstall help
        case agents tcp-tunnel review login git-credential logout mcp plugin mcp-server \
            app-server remote-control app completion update doctor debug execpolicy apply a \
            migrate-rollouts migrate-nfs-db responses-api-proxy cloud exec-server features help
            return 1
        case '*'
            # An unrecognized command word can be the top-level prompt.
            return 0
    end
end

complete -c codex \
    -n __codex_profile_context \
    -s p -l profile \
    -r -f \
    -a "(__codex_profile_names)"
