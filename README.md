# pumphouse-temp-graph
## RRD graph for 4 temperature sensors

## Scripts for ControlByWeb devices

#### intall rrdtool on Linux
```
apt-get update
apt-get install rrdtool
apt-get install librrds-perl
apt-get install libxml-simple-perl
```

#### get scripts from this repo

```
cbw_gettemp.sh
xw110_gettemp.sh

db_cbwbuilder.sh
db_xw110builder.sh

db_cbwpumpudpate.sh
db_xw110_thupdate.sh
```

* create directory RRDDIR /home/gunn/var/lib/cbw/rrdtemp
* run db_cbwbuilder.sh

* run db_cbwpumpupdate.sh as cron job every 5 min.
    * this calls script cbw_gettemp.sh with argument of temperature sensor number

* crontab entry
```
*/5 *  * * *  /home/gunn/bin/db_cbwpumpupdate.sh
```

```
cp db_cbwpumpupdate.sh ~/bin
cp pumptemp.cgi /usr/lib/cgi-bin
```
#### setup owner group
* check /var/www/cgi-bin

```
cd /var/www
chown -R www-data:www-data cgi-bin
```

* March 24, 2016
  * Changed RRDDIR data dir to /media/disk/rrd/var/lib/cbw/rrdtemp
    * Was here: RRDDIR /home/gunn/var/lib/cbw/rrdtemp

```
cd /home/gunn/var/lib/cbw/
chown -R www-data:www-data rrdtemp
```