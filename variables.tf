variable "display_name" {
  description = "The display name of the Administrative Unit."
  type        = string

}

variable "description" {
  description = "The description of the Administrative Unit."
  type        = string

}

variable "hidden_membership_enabled" {
  description = "Whether hidden membership is enabled for the Administrative Unit."
  type        = bool
  default     = false
}

variable "members" {
  description = "A list of members to be added to the Administrative Unit. This is managed separately using the `azuread_administrative_unit_member` resource."
  type        = list(string)
  default     = []
}

variable "roles" {
  description = "A map of roles to be assigned to members of the Administrative Unit. The keys are role names and the values are lists of member object IDs."
  type        = map(list(string))
  default     = {}

}