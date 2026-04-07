#!/bin/bash
export JAVA_HOME=/usr/local/openjdk-8/jre

####################################################################################
# DO NOT MODIFY THE BELOW ##########################################################

ssh-keygen -t rsa -P '' -f ~/.ssh/id_rsa
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 0600 ~/.ssh/authorized_keys

# DO NOT MODIFY THE ABOVE ##########################################################
####################################################################################

# Setup HDFS/Spark main here
# Start the SSH service
service ssh start

# Set Hadoop environment variables
# Note: Adjust the path according to your Dockerfile setup
export HADOOP_HOME=/opt/hadoop-3.3.6
export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

# Format HDFS NameNode - Important: This should only be done once!
# Check if the filesystem is not formatted already to avoid data loss
if [ ! -d "$HADOOP_HOME/data/nameNode" ]; then
    $HADOOP_HOME/bin/hdfs namenode -format
fi