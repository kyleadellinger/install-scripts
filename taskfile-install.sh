#!/usr/bin/env bash

if [ -z "$1" ] ; then
	echo "This script installs 'Task' (taskfile)."
	echo "Args expected: either 'deb' or 'rhel' should be provided as script arg."
	exit 1
elif [ "$1" = "deb" ] ; then
	echo "'deb' selected"
	curl -LJO 'https://dl.cloudsmith.io/public/task/task/setup.deb.sh'
	echo "Repo script downloaded. Now execute: 'sudo -E bash ./setup.deb.sh'"
	echo "Then, 'apt install task'"
	exit 0
elif [ "$1" = "rhel" ] ; then
	echo "'rhel' selected"
	curl -LJO 'https://dl.cloudsmith.io/public/task/task/setup.rpm.sh'
	echo "Repo script downloaded. Now execute: 'sudo -E base ./setup.rpm.sh'"
	echo "Then, 'dnf install task'"
	exit 0
else
	echo "ain't nobody know what you did. try again"
	exit 10
fi

