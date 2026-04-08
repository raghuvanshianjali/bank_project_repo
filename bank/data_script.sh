#!/bin/bash
	###########################################################################
	#author=anjali								  #
	#version=0.0.1								  #
	#description=move .dat files in /inprocess if their .flg file exists 	  #
	#            otherwise .dat move in /backlog and if .flg exists and their #
	#	     .dat not they also move in /backlog		          #
	###########################################################################
for i in `ls *.dat`
do
	name=`basename $i .dat` 
	
	if [ -f "$name.flg" ]
	then
		mv $i data/CR103/INPROCESS   #move .dat files in /inprocess
		rm $name.flg		     # remove .flg bcoz their .dat move in /inprocess
	else
		mv $i data/CR103/BACKLOG      #.dat files move in /backlog bcoz their .flg is not recieved
	fi
done
for j in `ls *.flg`
do
	mv $j data/CR103/BACKLOG	# move .flg in backlog bcoz their .dat is not recieved
done
