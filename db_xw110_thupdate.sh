#!/bin/sh

# CBW read tiny house temperature

PATH=/usr/bin:/bin
user=$(whoami)
CBWTEMP=/home/$user/bin/xw110_gettemp.sh

##########################################################################################
################ EDIT THE FOLLOWING LINES TO MATCH YOUR CONFIGURATION ####################
##########################################################################################

UNIT=e               # "m" for metric units or "e" for english units
MNTPNT="/media/backup/rrd"
TMPDIR="$MNTPNT/var/tmp/cbwtemp"		# Where the temp files will be stored. NO TRAILING SLASH
RRDDIR="$MNTPNT/var/lib/cbw/rrdtemp"	# This should be the same as RRDDIR in db_builder.sh
					#  where the RRD files will be stored. NO TRAILING SLASH
WWWUSER=www-data		# The web server user
WWWGROUP=www-data		# The web server group

DEBUG=n				# Enable debug mode (y/n).
				# When debug mode is enabled, the DB's are not updated

	if [ -d "${TMPDIR}" ];
		then
			cd ${TMPDIR}
		else
			mkdir ${TMPDIR}
			chown ${WWWUSER}:${WWWGROUP} ${TMPDIR}
			chmod 777 ${TMPDIR}
			cd ${TMPDIR}
	fi

	cd ${TMPDIR}

	TEMP1=$($CBWTEMP)

	if [ ${DEBUG} = "y" ]
	   then
		echo "Values found"
		echo "==============="
		echo "Tiny House temperature    :" ${TEMP1}

	   else
		rrdtool update ${RRDDIR}/tinyhouse.rrd N:${TEMP1}
	fi

