
variable "vpc_cidr" {
  description = "CIDR block for Secure AWS VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "my_ip" {
  description = "Trusted public IP address for SSH access"
  type        = string
}
