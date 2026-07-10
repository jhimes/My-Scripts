#!/bin/bash

################################
# Check Lansweeper agent version
################################

LsAgentVersion=$(grep -o "Ver.*" /Applications/LansweeperAgent/LsAgent.ini | cut -c 9-16)

echo "<result> $LsAgentVersion </result>"