variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}


variable "project" {
    type = string
  
}

variable "environment" {
    type = string
}

variable "vpc_tags" {
    type = map(string)
    default = {}
  
}

variable "igw_tags" {   
    type = map(string)
    default = {}
  
}

variable "public_subnet_cidrs" {
    type = list(string)
    default = ["10.0.1.0/24", "10.0.2.0/24"]
  
}

variable "private_subnet_cidrs" {
    type = list(string)
    default = ["10.0.11.0/24", "10.0.20.0/24"]
  
}

variable "database_subnet_cidrs" {
    type = list(string)
    default = ["10.0.21.0/24", "10.0.31.0/24"]
  
}

variable "public_subnet_tags" {
    type = map(string)
    default = {}
  
}

variable "private_subnet_tags" {
    type = map(string)
    default = {}
  
}

variable "database_subnet_tags" {
    type = map(string)
    default = {}
  
}

variable "public_rt_table_tags" { 
    type = map(string)
    default = {}
  
}

variable "private_rt_table_tags" {
    type = map(string)
    default = {}
  
}

variable "database_rt_table_tags" {
    type = map(string)
    default = {}
  
}

variable "eip_tags" {
    type = map(string)
    default = {}
  
}

variable "nat_gw_tags" {    
    type = map(string)
    default = {}
  
}

variable "is_peering_required" {
    type = bool
    default = false
  
}

variable "peering_tags" {
    type = map(string)
    default = {}
  
}