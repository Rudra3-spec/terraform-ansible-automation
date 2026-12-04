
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
    name                  = string
    machine_type          = string
    zone                  = string
    service_account_email = optional(string)
  }))

  validation {
    condition = alltrue([
      for vm in var.vms :
      can(regex("^(mongodb-db|nginx-web)-[0-9]{2}$", vm.name))
    ])

    error_message = "Invalid VM name. Allowed formats: mongodb-db-01, mongodb-db-02, nginx-web-01, etc."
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

