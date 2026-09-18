#fish_add_path (go env GOPATH)/bin  #GO-path-bin
set -x GOPATH $HOME/go
set -x PATH $PATH $GOPATH/bin
export GOLANG_PROTOBUF_REGISTRATION_CONFLICT=warn
direnv hook fish | source
set -g direnv_fish_mode disable_arrow
set -gx PATH /opt/homebrew/opt/gnu-sed/libexec/gnubin $PATH

if status is-interactive
    # Commands to run in interactive sessions can go here
end
