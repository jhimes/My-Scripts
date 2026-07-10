#!/bin/bash

AppleUpdates=`defaults read /Library/Preferences/com.apple.SoftwareUpdate LastRecommendedUpdatesAvailable`

echo "<result>$AppleUpdates</result>"