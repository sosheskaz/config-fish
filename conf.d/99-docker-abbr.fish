if status is-interactive; and not command -q docker
    if command -q container
        abbr -a docker container
    else if command -q podman
        abbr -a docker podman
    end
end
