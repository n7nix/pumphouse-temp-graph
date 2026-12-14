#!/bin/bash

# RRDCBW

PATH=/usr/bin:/bin

MNTPNT="/media/backup/rrd"
RRDDIR="$MNTPNT/var/lib/cbw/rrdtemp"	# This should be the same as RRDDIR in db_xw110update.sh
XW110_DATA_FILE="tinyhouse.rrd"

#######################################################################################
### YOU SHOULD NOT HAVE TO EDIT ANYTHING BELOW THIS LINE ##############################
#######################################################################################

clear

echo ""
echo "RRD_xw110 : database builder"
echo "-----------------------------"
echo "Creating: $RRDDIR/$XW110_DATA_FILE"
echo "Are you sure you want to create the database file ?"
echo -n "IT WILL OVERWRITE EXISTING DATA (y/n) "
read ANSWER
echo ""


if [ ${ANSWER} = "n" ]
then
	echo " "
	echo "Exiting..."
	echo " "
	exit 0

elif [ ${ANSWER} = "y" ]
then
	cd

	if [ ! -d ${RRDDIR} ]
	then
		mkdir ${RRDDIR} -p
	fi

	rrdtool create ${RRDDIR}/$XW110_DATA_FILE \
	--start 1127253600 \
	DS:tinyhouse:GAUGE:600:-50:150 \
	RRA:AVERAGE:0.5:1:600 \
	RRA:AVERAGE:0.5:6:700 \
	RRA:AVERAGE:0.5:24:775 \
	RRA:AVERAGE:0.5:288:797 \
	RRA:MIN:0.5:1:600 \
        RRA:MIN:0.5:6:700 \
        RRA:MIN:0.5:24:775 \
        RRA:MIN:0.5:288:797 \
	RRA:MAX:0.5:1:600 \
        RRA:MAX:0.5:6:700 \
        RRA:MAX:0.5:24:775 \
        RRA:MAX:0.5:288:797

	echo ""
	echo "Database files built..."
	echo ""
	echo "Listing database files created under ${RRDDIR} :"
	ls -lh ${RRDDIR}/
	echo ""
	echo "Now, you can setup the db_xw110_thupdate.sh script and set up a cron to run it"

else

	echo " "
	echo " y or n only!"
	echo "Exiting..."
	echo ""
	exit 1

fi
