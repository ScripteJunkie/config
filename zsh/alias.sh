source $HOME/.config/zsh/gitalias.sh

# alias rs="exec zsh"
alias rs="source ~/.zshrc"
alias c="clear"

alias jr="cd ~/Code/Github; eza -a"
alias jc="cd ~/Code; eza -a"
function jd() {cd "$PWD/$*"; eza -a}
function jt() {cd "$*"; eza -a}
alias jb="cd ../; eza -a"
alias jh="cd ~; eza"
alias jg="cd ~/Code/Github; eza"

alias o='open .'
alias oz='code ~/.zshrc ~/.config/zsh'

alias v='nvim $*'
# alias oc='code .'
function oc() {
    if [ -z "$SSH_CLIENT" ] || [ -z "$SSH_TTY" ]
    then
        code $*
    else
        vim $*
    fi
}

alias rb='bun run dev'
# Conflicts with ripgrep (aliased to rip)
alias rg="go run main.go"

function pk() {
    if [ -z "$1" ]; then
        echo "Usage: killport <port_number>"
        return 1
    fi
    PORT=$1
    PIDS=$(lsof -t -i:"$PORT")
    #   PROC=$(lsof -i:"$PORT" | awk 'NR>1 {print $1}' | sort -u | tr '\n' ' ')
    if [ -z "$PIDS" ]; then
        echo "No processes found running on port $PORT"
        return 0
    fi
    echo "Killing processes on port $PORT: $PIDS"
    #   echo "Killing processes ($PROC) on port $PORT: $PIDS"
    kill -9 $PIDS
}

function listports() {
    lsof -iTCP -sTCP:LISTEN -P -n | awk 'NR==1 {print $1, $2, "PORT"} NR>1 {split($9, a, ":"); print $1, $2, a[length(a)]}' | column -t
}

alias tinybench="""DEBUG=3 python -c 'from tinygrad.tensor import Tensor;
N = 1024; a, b = Tensor.rand(N, N), Tensor.rand(N, N);
c = (a.reshape(N, 1, N) * b.T.reshape(1, N, N)).sum(axis=2);
print((c.numpy() - (a.numpy() @ b.numpy())).mean())'
"""

function pycolors() {
python -c "def print_format_table():
for style in range(8):
for fg in range(30,38):
s1 = ''
for bg in range(40,48):
format = ';'.join([str(style), str(fg), str(bg)])
s1 += '\x1b[%sm %s \x1b[0m' % (format, format)
print(s1)
print('\n')

print_format_table()
"
}
