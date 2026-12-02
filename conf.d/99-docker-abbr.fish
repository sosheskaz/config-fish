if status is-interactive; and not command -q docker
    if command -q podman
        abbr -a docker podman
    else if command -q container
        abbr -a docker container
    end
end
