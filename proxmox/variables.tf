variable "pm_api_url" {
  description = "Proxmox API URL (e.g., https://proxmox.example.com:8006/api2/json)"
  type        = string
}

variable "pm_api_token_id" {
  description = "Proxmox API Token ID (e.g., terraform@pve!terraform)"
  type        = string
}

variable "pm_api_token_secret" {
  description = "Proxmox API Token Secret"
  type        = string
  sensitive   = true
}

variable "target_node" {
  description = "Target Proxmox node name"
  type        = string
}

variable "template_name" {
  description = "Existing cloud-init template to clone"
  type        = string
}

variable "vm_name" {
  description = "Name of the VM to create"
  type        = string
  default     = "ubuntu-vm"
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "sockets" {
  description = "Number of CPU sockets"
  type        = number
  default     = 1
}

variable "memory" {
  description = "Memory in MB"
  type        = number
  default     = 2048
}

variable "disk_size" {
  description = "Disk size (e.g., 10G)"
  type        = string
  default     = "10G"
}

variable "storage" {
  description = "Storage pool to use for the disk"
  type        = string
  default     = "local-lvm"
}

variable "network_bridge" {
  description = "Proxmox network bridge"
  type        = string
  default     = "vmbr0"
}

variable "ssh_user" {
  description = "SSH username for cloud-init"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "SSH public key to inject"
  type        = string
}

variable "cluster_name" {
  type    = string
  default = "homelab"
}

variable "default_gateway" {
  type    = string
  default = "10.0.0.1"
}

variable "talos_cp_01_ip_addr" {
  type    = string
  default = "10.0.1.80"
}

variable "talos_worker_01_ip_addr" {
  type    = string
  default = "10.0.1.81"
}

variable "talos_worker_02_ip_addr" {
  type    = string
  default = "10.0.1.81"
}


variable "proxmox_password" {
  description = "Proxmox Password"
  type        = string
  sensitive   = true
}