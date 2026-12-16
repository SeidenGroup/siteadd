#!/QOpenSys/pkgs/bin/bash
# This script wraps yum with the right settings for your chroot and PHP version.

# yum needs it for curl, in case someone uses QSH instead of ssh/QP2TERM...
export QIBM_MULTI_THREADED=Y

# we want GNU coreutils when possible, ensure it
export PATH=/QOpenSys/pkgs/bin:$PATH

PHPVER="xPHPVER"
CHROOTPREFIX="xCHROOTPREFIX"

# If a repo doesn't exist, then using enable/disablerepo will cause yum to bail.
# We need to check if it exists and build up a set of parameters.
REPOARGS=""
for repo in $(yum repolist all | sed '1d;$d' | cut -f 1 -d ' '); do
	case "$repo" in
	seiden_stable_*)
		;;
	*)
		continue
		;;
	esac
	# Extract the version and format it the same way as PHPVER
	just_numeric=$(echo "$repo" | tr -d -c 0-9)
	REPO_PHPVER="${just_numeric:0:1}.${just_numeric:1:1}"
	if [ "$REPO_PHPVER" = "$PHPVER" ]; then
		REPOARGS="$REPOARGS --enablerepo=$repo"
	else
		REPOARGS="$REPOARGS --disablerepo=$repo"
	fi
done

# don't exec because of that MT variable
yum --installroot="$CHROOTPREFIX" \
	$REPOARGS $*
