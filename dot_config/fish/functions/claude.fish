function claude --wraps=claude --description 'Launch claude with SHELL forced to bash for consistent subprocess behavior'
    env SHELL=/bin/bash /usr/bin/claude $argv
end
