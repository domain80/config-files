# Completions for nvim-to (https://github.com/domain80/nvim-to)

set -l pulling '__fish_seen_subcommand_from pull'
set -l plain 'not __fish_seen_subcommand_from pull completions'

complete -c nvim-to -f

# nvim-to [ssh options] user@host
complete -c nvim-to -n $plain -a pull -d 'Copy a config to this machine'
complete -c nvim-to -n $plain -a completions -d 'Shell completions for nvim-to'
complete -c nvim-to -n 'not __fish_seen_subcommand_from completions' -a '(__fish_complete_user_at_hosts)' -d 'Server'
complete -c nvim-to -s h -l help -d 'Show help'
complete -c nvim-to -s v -l version -d 'Show the version'

# ssh options, passed on as they are
complete -c nvim-to -n $plain -s i -r -F -d 'ssh: key file'
complete -c nvim-to -n $plain -s p -x -d 'ssh: port'
complete -c nvim-to -n $plain -s l -x -a '(__fish_complete_users)' -d 'ssh: login name'
complete -c nvim-to -n $plain -s J -x -d 'ssh: jump host'
complete -c nvim-to -n $plain -s F -r -F -d 'ssh: config file'
complete -c nvim-to -n $plain -s o -x -d 'ssh: option'
complete -c nvim-to -n $plain -s 4 -d 'ssh: IPv4 only'
complete -c nvim-to -n $plain -s 6 -d 'ssh: IPv6 only'

# nvim-to pull [options] SOURCE
complete -c nvim-to -n $pulling -l dir -x -d 'Config folder in the source (repeat for several)'
complete -c nvim-to -n $pulling -l into -r -a '(__fish_complete_directories)' -d 'Folder to put it in here'
complete -c nvim-to -n $pulling -l ref -x -a 'main master' -d 'Branch or tag (git only)'
complete -c nvim-to -n $pulling -l replace -d 'Make it your config; yours is kept'
complete -c nvim-to -n $pulling -s i -r -F -d 'ssh: key file'
complete -c nvim-to -n $pulling -s p -x -d 'ssh: port'
complete -c nvim-to -n $pulling -s J -x -d 'ssh: jump host'
complete -c nvim-to -n $pulling -s F -r -F -d 'ssh: config file'
complete -c nvim-to -n $pulling -s o -x -d 'ssh: option'
# A source is a server, a local repository folder, or a link
complete -c nvim-to -n $pulling -F -d 'Local repository'
complete -c nvim-to -n $pulling -a 'https://github.com/ https://gitlab.com/ git@github.com:' -d 'Repository link'

# nvim-to completions [fish | install]
complete -c nvim-to -n '__fish_seen_subcommand_from completions' -a fish -d 'Print the fish completions'
complete -c nvim-to -n '__fish_seen_subcommand_from completions' -a install -d 'Install them for fish'
