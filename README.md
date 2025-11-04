=======

# Repository Name: kubernetes-ubuntu

## Project Description
Kubernetes build out using ansible playbooks and roles on Ubuntu server 24.04.3 LTS using versions of software listed below

# Kubernetes Cluster Build Using Ansible Roles

## Kubernetes cluster built using Virtualbox and Ansible roles.

### Network Layout For Cluster
  - Public Network 10.0.1.xxx
  - Pod Network CIDR 10.240.0.0/16

### Ansible Playbooks Used To Build Kubernetes Cluster
  - playbooks/controlplane-playbook.yml
  - playbooks/worker-playbook.yml

### Update playbooks/group_vars/all.yml to change version(s) of containerd, kubernetes, enable or disable calico network overlay
  - containerd_version: 1.7.28
  - k8s_version: 1.33.0-1.1
  - nfs_csi_version: 4.12.1
  - cilium_version: v1.18.3
  - cilium_cli_version: v0.18.8
  - hubble_cli_version: v1.18.3
  - calico_version: v3.31.0
  - kube_vip_version: 0.9.1 # Helm chart version
  - nerdctl_version: 2.1.6
  - gatewayapi_version: 1.4.0

### Current Ansible File and Directory Layout

playbooks/
├── ansible.cfg
├── ansible-controller.yml
├── cilium_install.sh
├── cilium_values.yaml
├── controlplane-playbook.yml
├── deploy-sshkey.yml
├── group_vars
│   └── all.yml
├── inventory.yml
├── join-command
├── join-worker-command
├── roles
│   ├── common
│   │   ├── handlers
│   │   │   └── main.yml
│   │   └── tasks
│   │       ├── deploy-sshkey.yml
│   │       └── main.yml
│   ├── config_nfs_client
│   │   ├── files
│   │   ├── handlers
│   │   └── tasks
│   │       ├── main.yml
│   │       └── setup_nfs_client.yml
│   ├── config_nfs_server
│   │   ├── files
│   │   ├── handlers
│   │   │   └── main.yml
│   │   └── tasks
│   │       ├── create_mount_filesystem.yml
│   │       ├── main.yml
│   │       ├── setup_disk_lvm.yml
│   │       ├── setup_nfs_csi_driver.yml
│   │       └── setup_nfs_server.yml
│   ├── controlplane
│   │   ├── files
│   │   │   ├── calico-custom-resources.yml
│   │   │   ├── kube_vip_custom_values.yml
│   │   │   ├── metrics-server-manifest.yaml
│   │   │   └── old
│   │   │       ├── calico.yaml
│   │   │       └── tigera-operator.yaml
│   │   ├── handlers
│   │   │   └── main.yml
│   │   ├── tasks
│   │   │   ├── feathrex_user_env.yml
│   │   │   ├── k8s_calico_install.yml
│   │   │   ├── k8s_cilium_install.yml
│   │   │   ├── k8s_kube_vip_install.yml
│   │   │   ├── k8s_metrics_server_install.yml
│   │   │   ├── k8s_prereqs.yml
│   │   │   ├── k8s_startup.yml
│   │   │   ├── k8s_vpa_install.yml
│   │   │   ├── main.yml
│   │   │   └── update_ca_cert.yml
│   │   └── templates
│   │       ├── kube-vip-config.yaml.j2
│   │       └── kube-vip-config.yaml.j2.backup
│   ├── k8s-rolling-update
│   │   ├── defaults
│   │   │   └── main.yml
│   │   ├── handlers
│   │   │   └── main.yml
│   │   ├── meta
│   │   │   └── main.yml
│   │   ├── README.md
│   │   ├── tasks
│   │   │   ├── cordon_drain.yml
│   │   │   ├── kubeadm_node_upgrade.yml
│   │   │   ├── main.yml
│   │   │   ├── ubuntu.yml
│   │   │   ├── uncordon.yml
│   │   │   ├── update_primary_controller.yml
│   │   │   ├── update_secondary_controllers.yml
│   │   │   └── update_software.yml
│   │   ├── tests
│   │   │   ├── inventory
│   │   │   └── test.yml
│   │   └── vars
│   │       └── main.yml
│   ├── kube-vip
│   │   ├── tasks
│   │   └── templates
│   │       ├── kube-vip-arp-manifest.yml.j2
│   │       ├── kube-vip-arp-manifest.yml.j2.orig
│   │       ├── original-manifest.yml
│   │       ├── rbac.yaml
│   │       └── test.yml
│   └── workernodes
│       ├── handlers
│       │   └── main.yml
│       └── tasks
│           └── main.yml
└── worker-playbook.yml

33 directories, 62 files
