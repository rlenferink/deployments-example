# Deployments example setup

This repo contains an example on how Ansible can be used in a homelab environment.

The repo structure:

* [ansible](./ansible): The Ansible configuration for managed nodes. Also see the [Ansible README](./ansible/README.md).
* [systemd-container-files](./systemd-container-files): Extra systemd container files that will be copied to the target nodes.

## Disclaimer

This repository is carefully created, but only tested on Rocky Linux as RedHat based distribution.

Rocky Linux versions tested:
* Rocky Linux 8
* Rocky Linux 9
* Rocky Linux 10

## Rocky Linux installation

This repository is tested against the [`example-vm1.loc`](./ansible/host_vars/example-vm1.loc), which is installed
with Rocky Linux 10.0 with the following options selected in the Anaconda installer:

Software Selection: `Minimal Install`
* Additional software for Selected Environment: `Container Management`

Root account:
* Enable root account
* Fill in your password
* Enable the `Allow root SSH login with password` checkbox

Then, after installation, execute a `ssh-copy-id` of your own key to the VM for a passwordless connection.

Optionally execute a `dnf update -y && reboot` on the target node before configuring it with Ansible.
