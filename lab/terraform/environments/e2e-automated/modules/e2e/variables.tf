variable "proxmox_bpg_version" {
	type		=	string
	description	=	"sets bpg provider version"
	default		=	"0.125.0"
	const		=	true
}

variable "proxmox_endpoint" {
	type		=	string
	const		=	true
}

variable "proxmox_api_token" {
	type		=	string
	description	=	"identity for proxmox API calls"
}

variable "proxmox_node_name" {
	type		=	string
	description	=	"hostname of proxmox node"
	default		=	"pve"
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