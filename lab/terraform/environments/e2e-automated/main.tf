
module "e2e" {
  source = "./modules/e2e"

  proxmox_endpoint = var.proxmox_endpoint
  proxmox_api_token = var.proxmox_api_token
}
