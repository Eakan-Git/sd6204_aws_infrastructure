variable "region" {
  default = "ap-southeast-1"
}

variable "name" {
  description = "Prefix for every resource, also the EKS cluster name"
  default     = "sd6204"
}

variable "kubernetes_version" {
  default = "1.35"
}

variable "node_instance_type" {
  default = "t3.medium"
}

variable "jenkins_instance_type" {
  default = "t3.medium" # Jenkins + Docker builds need >= 4 GB RAM
}

variable "ssh_public_key_path" {
  default = "~/.ssh/id_ed25519.pub"
}

variable "ssh_cidr" {
  description = "Your public IP as x.x.x.x/32, the only address allowed to SSH into Jenkins"
  type        = string
}

variable "lab_account_id" {
  type        = string
  description = "AWS account approved for the SD6204 lab"
  validation {
    condition     = can(regex("^[0-9]{12}$", var.lab_account_id))
    error_message = "Set lab_account_id to your 12-digit lab account ID."
  }
}

variable "webhook_cidrs" {
  type        = list(string)
  description = "IPv4 ranges from the GitHub meta API hooks list"
  default     = []
}
