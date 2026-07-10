#!/bin/bash

# Terminal command you want to monitor
command_to_run="mdatp"

# Approximate number of seconds you expect the command to take
expected_time="10"

start_time=$(date +%s)

$command_to_run &> /dev/null

end_time=$(date +%s)

duration=$((end_time - start_time))

if [[ "$duration" -gt "$expected_time" ]]; then
 echo "Abnormal Run Time - $duration seconds"
 exit 1
else
 echo "Normal Run Time - $duration seconds"
 exit 0
fi