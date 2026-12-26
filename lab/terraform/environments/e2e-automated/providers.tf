terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = var.proxmox_bpg_version
    }
  }
}
provider "proxmox" {
  endpoint = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure = true
  ssh {
	agent = false 
	username = "terraform"
	private_key = file("./id_rsa")
  }
}

