terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = var.proxmox_bpg_version
    }
  }
}
data "local_file" "ssh_public_key" {
    filename = "./id_rsa.pub"
}
resource "proxmox_virtual_environment_file" "user_data_cloud_config" {
    content_type = "snippets"
    datastore_id = var.proxmox_snippets_storage_id
    node_name = var.proxmox_node_name

    source_raw {
        data = <<-EOF
        #cloud-config
        hostname: vm1
        manage_etc_hosts: true
        fqdn: vm1
        chpasswd:
          expire: False
        users:
          - default
          - name: ubuntu
            ssh_authorized_keys:
              - ${trimspace(data.local_file.ssh_public_key.content)}
	EOF

	file_name = "user-data-cloud-config.yaml"
    }
}

resource "proxmox_virtual_environment_vm" "vm1" {
  name = "vm1"
  node_name = var.proxmox_node_name

  agent {
    enabled = false 
  }

  cpu {
    cores = 2
  }
  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = var.proxmox_vmvol_storage_id
    import_from = proxmox_virtual_environment_download_file.ubuntu_cloud_minimal.id
    interface = "virtio0"
    iothread = "true"
    discard = "on"
    size = 20
  }

  initialization {
    datastore_id = var.proxmox_vmvol_storage_id
    ip_config {
      ipv4 {
        address = var.proxmox_vm1_ip
      }
    }
    user_data_file_id = proxmox_virtual_environment_file.user_data_cloud_config.id

  }

  network_device {
    bridge = "vmbr0"
  }
}

resource "proxmox_virtual_environment_download_file" "ubuntu_cloud_minimal" {
  content_type = "import"
  datastore_id = "local"
  node_name = var.proxmox_node_name
  url = "https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img"
  file_name = "jammy-server-cloudimg-amd64.qcow2"
}

