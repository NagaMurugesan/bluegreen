variable "aws_region" {
  type    = string
  default = "us-west-2"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  description = "SSH key pair name (optional, set to '' to disable SSH access)"
  default = ""
}

variable "tester_cidr" {
  type    = string
  description = "CIDR from which testers will access the instances directly (e.g., office IP or 0.0.0.0/0 for open)"
  default = "0.0.0.0/0"
}

variable "active_color" {
  type    = string
  description = "Which environment receives production traffic: 'blue' or 'green'"
  default = "blue"
  validation {
    condition     = contains(["blue","green"], lower(var.active_color))
    error_message = "active_color must be 'blue' or 'green'"
  }
}

variable "create_route53" {
  type    = bool
  default = false
}

variable "hosted_zone_id" {
  type    = string
  default = ""
}

variable "record_name" {
  type    = string
  default = ""
}

variable "auto_demote" {
  type    = bool
  description = "If true, Terraform will attempt to stop the demoted instance via local aws cli."
  default = false
}
