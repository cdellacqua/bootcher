# Regular users log in to fish, while their login shell stays bash.
#
# sshd runs `ssh host cmd` through the login shell, as do scp, rsync, Ansible
# and scripts: they all expect a POSIX shell, and fish quietly misparses them.
# So the login shell is bash, and only an interactive login (a terminal, or
# `ssh host` with no command) becomes fish. /etc/profile sources this, last,
# for login shells only.
#
# The shell that sshd, login and `su -` start is named `-bash`; one asked for
# by name (`ssh -t host bash -l`) isn't, and stays bash. So does root's.
case $- in
*i*)
	case $0 in
	-*)
		if [ "$(id -u)" -ge 1000 ] && command -v fish >/dev/null 2>&1; then
			exec fish --login
		fi
		;;
	esac
	;;
esac
