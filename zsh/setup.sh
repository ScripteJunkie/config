
OS="`uname`"

case $OS in
    SunOS*)
        OS="SOLARIS"
        alias ls='ls --color=auto'
    ;;
    Darwin*)  OS="OSX" ;;
    Linux*)   OS="LINUX" ;;
    FreeBSD*)
        OS="FREEBSD"
        alias ls='ls -G'
    ;;
    WindowsNT*)    OS="WINDOWS" ;;
esac
# https://stackoverflow.com/questions/394230/how-to-detect-the-os-from-a-bash-script
