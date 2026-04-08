#!/bin/bash
        ###########################################################################
	#author=anjali								  #
	#version=0.0.1								  #
	#description=this file check reportname in sql table if report  matches   #
        #            then it move file in processing/                             #
	#                                                                         #
	#	     	                                                          #
	###########################################################################


cd data/CR103/INPROCESS

report_name=`sqlplus -s anjali/123456 <<EOF
set heading off;
set feedback off;
set pagesize 0;
select report_name from CR103_CREDIT_REPORTS;
EOF`
for i in `ls`
do
	for j in $report_name
	do
		if [ $i = $j ]
		then
			mv "$i" ../processing

		fi
	done
done


