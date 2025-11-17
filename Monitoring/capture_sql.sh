#!/bin/ksh
. ~db2p01/.profile
homeDir=$HOME
dir=$homeDir/scripts
outdir=$dir/archive
cd $outdir
for i in `db2 list db directory|grep alias|awk '{ for(i=3; i<=NF; i++){ printf "%s",$i }}'|sed 's/=/ /g'`
{
$homeDir/sqllib/bin/db2 get snapshot for dynamic sql on $i  > $i.sql_snap.`date +%m%d%y.%H%M%S`
}
gzip * 
/usr/bin/find $dir/archive/*.gz -type f -mtime +5 -exec rm {} \;
