#!/bin/bash

#Created by Johnny Himes for MacAdmins. This will get the computers current country of origin and then it will name the machine Country of Origin + Seerial. Example: US-abc123defg

# Get Country of Origin based on IP

Country=$(curl ipinfo.io/country)

# Extract the serial number from system profiler
serial_number=$(system_profiler SPHardwareDataType | awk '/Serial/ {print $4}')

# Combine Country and serial into one name

ComputerName=$"$Country-$serial_number"

# Validate that the serial number was successfully retrieved
if [ -n "$serial_number" ]; then
    echo "Setting computer name to: $ComputerName"
    
    # Set all three required naming parameters in macOS
    #/usr/sbin/scutil --set ComputerName "$ComputerName"
    #/usr/sbin/scutil --set HostName "$ComputerName"
    #/usr/sbin/scutil --set LocalHostName "$ComputerName"
    
    # Flush DNS cache to ensure settings apply immediately
    #/usr/bin/dscacheutil -flushcache
    
    # Report the new name back to Jamf Pro
    #/usr/local/bin/jamf recon
else
    echo "Error: Could not retrieve hardware serial number."
    exit 1
fi
