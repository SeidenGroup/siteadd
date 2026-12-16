#!/QOpenSys/usr/bin/sh
# This script runs PHP with the INI for the site, and sets any additional variables.

# Set for the sake of the CLI as curl needs it when invoked in ILE contexts,
# should be benign for CGI
QIBM_MULTI_THREADED=Y
export QIBM_MULTI_THREADED

# Set INI location
PHPRC=xPHPDIR
PHP_INI_SCAN_DIR=xPHPDIR/conf.d
export PHPRC PHP_INI_SCAN_DIR

# Set LIBPATH here if using a chroot
m4_ifelse(xCHROOTPREFIX, `', `', `LIBPATH=xCHROOTPREFIX/QOpenSys/pkgs/lib:/QOpenSys/pkgs/lib:/QOpenSys/usr/lib')
m4_ifelse(xCHROOTPREFIX, `', `', `export LIBPATH')

# For CLI contexts we can't exec due to QIBM_MULTI_THREADED only applying on
# creation of new jobs. For CGI, at least, it starts in a threadsafe world, so
# we can take that optimization there.
# We should check if the job is multithreaded already, but checking for that
# seems expensive.
m4_ifelse(xEXECUTABLE, `bin/php-cgi', `exec') xCHROOTPREFIX/QOpenSys/pkgs/xEXECUTABLE "$@"
