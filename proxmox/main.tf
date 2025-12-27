terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.60.0"
    }
    talos = {
      source = "siderolabs/talos"
      version = "0.5.0"
    }
  }
}

provider "proxmox" {
  endpoint = "https://10.0.0.29:8006/api2/json"
  username = "root@pam"
  password = var.proxmox_password
  insecure = true
}