#!/usr/bin/env bash

# retrieve binary
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
# for specific version, replace $(curl -L -s $url) with specific version

# retrieve sha
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256"

# validate
CHECK=$(echo "$(cat kubectl.sha256) kubectl" | sha256sum --check)
if [ "$CHECK" = "kubectl: OK" ]
then
	sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
	echo "Success!"
else
	echo "Validate kubectl sha failed!"
	exit 1
fi
