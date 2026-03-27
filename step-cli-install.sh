#!/usr/bin/env bash
set -e

function deb_install () {
    apt-get update && apt-get install -y --no-install-recommends curl vim gpg ca-certificates
    curl -fsSL https://packages.smallstep.com/keys/apt/repo-signing-key.gpg -o /etc/apt/trusted.gpg.d/smallstep.asc
    echo 'deb [signed-by=/etc/apt/trusted.gpg.d/smallstep.asc] https://packages.smallstep.com/stable/debian debs main' | tee /etc/apt/sources.list.d/smallstep.list

    apt-get update && apt-get -y install step-cli
}

function rhel_smallstep_repo_add () {
    cat << EOF > /etc/yum.repos.d/smallstep.repo
[smallstep]
name=Smallstep
baseurl=https://packages.smallstep.com/stable/fedora/
enabled=1
repo_gpgcheck=0
gpgcheck=1
gpgkey=https://packages.smallstep.com/keys/smallstep-0x889B19391F774443.gpg
EOF
}

function rhel_install () {
    dnf makecache && dnf install -y step-cli step-ca
}

[ "$1" = 'rhel' ] && rhel_smallstep_repo_add && rhel_install
[ "$1" = 'deb' ] && deb_install

