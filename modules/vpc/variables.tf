variable "name" {
    description = "Name prefix for all resources, e.g. dev or prod"
    type        = string   
}

variable "vpc_cidr" {
    description = "CIDR block for vpc"
    type = string 
}

variable "azs" {
    description = "Two availability zones to use"
    type        = list (string)
    default     = ["ap-south-1a","ap-south-1b"]
}

