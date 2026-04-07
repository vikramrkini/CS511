#!/bin/bash

####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

/etc/init.d/ssh start
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/shared_rsa

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

# Start HDFS/Spark worker here

# bash

# Set Hadoop environment variables
# Note: Adjust the path according to your Dockerfile setup
export HADOOP_HOME=/opt/hadoop-3.3.6
export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

# In a typical Hadoop setup, DataNode and NodeManager services are started 
# automatically by the scripts run on the main node. However, if needed, 
# specific commands to start these services can be included here.

# Example (usually not required):
# $HADOOP_HOME/sbin/hadoop-daemon.sh start datanode
# $HADOOP_HOME/sbin/yarn-daemon.sh start nodemanager

# Keep the container running (useful if you want to attach and interact with it)
tail -f /dev/null