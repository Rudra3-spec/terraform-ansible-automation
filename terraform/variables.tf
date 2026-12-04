variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "subnetwork" {
  type = string
}
variable "vms" {
  type = list(object({
    name         = string
    machine_type = string
    zone         = string
    service_account_email = optional(string)
  }))

  validation {
    condition = alltrue([
      for vm in var.vms :
      can(regex("^(mongo-db|nginx-web)-[1-9][0-9]*$", vm.name))
    ])
    error_message = "Invalid VM name. Only names like mongo-db-1, mongo-db-2, etc. are allowed."
  }
  validation {
    condition = alltrue([
      for vm in var.vms :
      contains(["e2-medium"], vm.machine_type)
    ])
    error_message = "Invalid machine type. Only e2-medium is allowed."
  }

  validation {
    condition = alltrue([
      for vm in var.vms :
      contains(["asia-south1-a"], vm.zone)
    ])
    error_message = "Invalid zone. Only asia-south1-a is allowed."
  }
}
variable "ansible_ssh_public_key" {
  type = string
}
