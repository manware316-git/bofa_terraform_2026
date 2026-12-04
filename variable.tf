#region name
variable "cloud_region" {
   description = "name of aws region" # optional
   default = "us-east-2" # default value optional
  type = string # optinal
  
} 

#variable "ami" {}
#variable "type" {}
#variable "sname" {}

variable "os_image" {}
variable "vm_size" {}
variable "vm_name" {}
variable "vm_key_name" {}
variable "vpc_info" {}
#variable "cloud_region" {}
variable "vpc_subnet_range" {}
variable "vpc_subnet_name" {}
variable "vpc_public_ip" {
    type = bool 
}
variable "aws_key_name" {}