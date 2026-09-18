function ll --wraps=ls --wraps='eza -l -g --icons' --wraps='ls -lh' --description 'alias ll ls -lh'
    ls -lh $argv
end
