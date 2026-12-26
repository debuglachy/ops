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


