variable "environment" {
  type        = string
  description = "Deployment environment (e.g., dev, staging, prod)"
  default     = "dev"

  
}

variable "project" {
  type        = string
  description = "Project name for resource naming and tagging"
  default     = "myapp"
}

variable "location" {
  type        = string
  description = "value"
  default     = "West Europe"
}

variable "vm_sizes" {
  type        = map(string)
 description = "Mapping of environment to VM size"
  default = {
    dev     = "Standard_B1s"
    staging = "Standard_B2s"
    prod    = "Standard_D4s_v3"
  }
}

variable "tags_extra" {
  type        = map(string)
  description = "Additional tags to merge with base tags"
  default     = {}
}
