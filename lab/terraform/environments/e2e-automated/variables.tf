variable "proxmox_bpg_version" {
	type		=	string
	description	=	"sets bpg provider version"
	default		=	"0.125.0"
	const		=	true
}

variable "proxmox_endpoint" {
	type		=	string
	description	=	"endpoint address of proxmox"
	const		=	true
}

variable "proxmox_api_token" {
	type		=	string
	description	=	"identity for management commands"
}

variable "proxmox_snippets_storage_id" {
	type		=	string
	description	=	"storage id containing contents: snippets"
	default		=	"local-lvm"
}

variable "proxmox_vmvol_storage_id" {
	type		=	string
	description	=	"storage id containing contents: vm volumes"
	default		=	"local-lvm"
}

variable "proxmox_vm1_ip" {
	type		=	string
	description	=	"ip assigned to vm1"
	const		=	true
}
