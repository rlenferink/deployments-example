# Ansible configuration

This folder contains the Ansible configuration of the nodes specified in the [`host_vars`](host_vars) directory.

## Getting started

Get started by installing Ansible on the node used as executor:

```bash
python3 -m pip install -r requirements.txt
```

Also execute the following commands:

* `dnf install python3-passlib`

## Use collections from Ansible Galaxy

Install Ansible collections specified in the `requirements.yml`:

```bash
ansible-galaxy collection install -r requirements.yml
```

## Use roles from Ansible Galaxy

The playbook relies on roles provided by the Ansible community. These are downloaded using Ansible Galaxy and are stored
in the [`roles.galaxy`](roles.galaxy) folder.

New roles can be added to the [`requirements.yml`](requirements.yml). After adding a role run the command below to download
the role.

```bash
ansible-galaxy role install -r requirements.yml

# In case versions are changed
ansible-galaxy role install -r requirements.yml --force
```

## How-to use Ansible Vault

Passwords and secrets are encrypted using Ansible Vault to prevent others from reading plain-text passwords or from
accidentally sharing a secret.

First create a `vault-password` file with the password you want to encrypt your sensitive data with. Ensure this file
is not committed to the repo! (if it is named `vault-password`, it will automatically be excluded in the `.gitignore`).

Files can be encrypted using: 

```bash
ansible-vault encrypt --vault-password-file ./vault-password group_vars/local/local-users.yml
```

Single strings can be encrypted using:

```bash
ansible-vault encrypt_string --vault-password-file ./vault-password 'the_secret' --name 'the_name'
```

Run the following command to decrypt inline strings:

```bash
ansible -i inventories/system example-vm1.loc -m debug -a 'var=local_users_password_salt' --vault-password-file ./vault-password
```

Already encrypted files can be edited using:

```bash
ansible-vault edit --vault-password-file ./vault-password group_vars/local/local-users.yml
```

Already encrypted files can be decrypted using:

```bash
# NOTE: This saves the secret content unencrypted on disk.
#       Be sure to check that the 'edit' command is not sufficient.
ansible-vault decrypt --vault-password-file ./vault-password group_vars/local/local-users.yml
```

## Running the playbook

Create a new file containing the password used to encrypt/decrypt the Ansible Vault variables.
Create the password file as follows:

```bash
read -s VAULT_PASS
echo -n "$VAULT_PASS" > ./vault-password
```

To run the whole playbook run:

```bash
./execute_local.sh -l example-vm1.loc
```

The script wraps the following command:

```bash
ansible-playbook -i inventories/system playbook.yml --vault-password-file ./vault-password -l example-vm1.loc
```

To run tasks with a specific tag for a specific node run one of the following:

```bash
# Using the wrapper script
./execute_local.sh -l example-vm1.loc -t systemd

# Using ansible-playbook
ansible-playbook -i inventories/system playbook.yml --vault-password-file ./vault-password -l example-vm1.loc -t systemd
```
