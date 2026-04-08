#!/bin/bash
	###########################################################################
        #author=anjali                                                            #
        #version=0.0.1                                                            #
        #description=create .ind that contain meta data and move into /proceed    #
        ###########################################################################

cd data/CR103/processing   
for i in `ls`
do
	name=`basename $i .dat`
	touch $name.ind		#create empty .ind for .dat 
	file_name=`echo $name.ind`
	n=1
	cat $i|while read line
	do
		if [ $n -ge 2 -a $n -le 8 ]
		then
			echo "$line" >> $file_name
		elif [ $n -gt 8 ]
		then
			break
		fi
		let n++
	done
	mv "$file_name" ../proceed     #move .ind in /proceed
done
	
		
