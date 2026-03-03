# CheckMK Ansible Playbooks

## Getting Started

update hosts with checkmk hosts, updating the checkmk_site variable as well.
build each host group_vars with ansible-vault

## Deployment

Playbook will verify checkmk_site variable and correct omd user execution
**ansible-playbook -vvv playbooks/checkmk_checkit.yml

Playbook will return CheckMK version, Sites, Plugins, Python modules
**ansible-playbook -vvv playbooks/checkmk_preflight.yml

Playbook will backup current site and disable all plugins
**ansible-playbook -vvv playbooks/checkmk_pre_upgrade.yml

Playbook will upgrade checkmk:
      "2.3.0p31": "2.3.0p42"
      "2.3.0p34": "2.3.0p42"
      "2.3.0p42": "2.4.0p21"
**ansible-playbook -vvv playbooks/checkmk_upgrade.yml

Playbook will cleanup old plugins, download and install new updated plugins
**ansible-playbook -vvv playbooks/checkmk_plugins_remove_install.yml --extra-vars "plugin_repo=https://github.com/iqfiber/V2_checkmk_plugins"

