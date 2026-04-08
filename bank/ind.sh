#!/bin/bash
	###########################################################################
        #author=anjali                                                            #
        #version=0.0.1                                                            #
        #description=extract data from .ind and change into csv and redirect data #
        #            into ind.txt file                                            #
        ###########################################################################


for i in `ls data/CR103/proceed/`
do
	a=`cat data/CR103/proceed/$i|awk -F":" '{print $2}'|sed 's/$/,/g'|tr -d "\n"` # extract second field from .ind 
	echo "$a" >> ind.txt
done
	
		
