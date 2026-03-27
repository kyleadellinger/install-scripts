#!/usr/bin/env bash
set -e
#apt-get update
#apt-get install -y wget apt-transport-https software-properties-common
#source /etc/os-release
## note: version_id is "24.04"

. /home/bobx/stuff/install_scripts/helpers.sh

function deb_prereqs() {
	info_printer "Checking prerequisites"
	apt-get update && apt-get install -y wget apt-transport-https software-properties-common
	info_printer "Prerequisites complete"
}

function deb_install() {
    info_printer "Obtain .deb package"
    wget -q https://packages.microsoft.com/config/ubuntu/$VERSION_ID/packages-microsoft-prod.deb
    dpkg -i packages-microsoft-prod.deb
    apt-get update
    apt-get install -y powershell
    info_printer "Installation complete"
}

parseCmdLine
