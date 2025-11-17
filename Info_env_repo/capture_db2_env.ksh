#!/usr/bin/ksh
# name: capture_db2_env.ksh
# desc:	collect db2 env variables to file
myDB=xdmssg
myOwner=`db2set db2instance`
myOutputDir=$HOME
myOutputFile=jess_coll_db2_env.txt
db2 connect to ${myDB}
db2 attach  to ${myOwner} 
db2level   	> ${myOutputDir}/${myOutputFile}	
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* DB2 SET" 
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2set 		>> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* DB2 DBM CFG "
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2 get dbm cfg	show detail >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* DB2 DB CFG for Specific DB"
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2 get db cfg for ${myDB} show detail >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* DB2 Node Directory "
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2 list node directory >> ${myOutputDir}/${myOutputFile}
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* LIst tablespaces " 
echo "###########################################" 
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2 connect to ${myDB}
db2 list tablespaces show detail >> ${myOutputDir}/${myOutputFile}
db2 terminate
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
echo "* List apps "
echo "###########################################"
echo "###########################################" >> ${myOutputDir}/${myOutputFile}
db2 list applications show detail	>> ${myOutputDir}/${myOutputFile}


