# This project is called using Ansible Playbook (ops/lab/ansible/playbooks/e2e-automated/e2e-automated.yaml)

module "e2e" {
  source = "./modules/e2e"

  proxmox_vm1_ip = var.proxmox_vm1_ip
  proxmox_endpoint = var.proxmox_endpoint
  proxmox_api_token = var.proxmox_api_token
  proxmox_node_name = var.proxmox_node_name
  proxmox_vmvol_storage_id = var.proxmox_vmvol_storage_id
  proxmox_snippets_storage_id = var.proxmox_snippets_storage_id
}

output "dest_vm_ip" {
  value  =  var.proxmox_vm1_ip
}