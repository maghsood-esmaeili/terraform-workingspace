<<<<<<< HEAD
=======
<<<<<<< HEAD
variable "aws_users" {
    description = "List of AWS users"
    type = list(string)
    default = ["neo", "maghsood", "ghazal"]
}

variable "hero_users" {
    type = map(string)
    description = "The ability of users"

    default = {
      "neo" = "airbander"
      "maghsood" = "earthbander"
      "ghazal" = "firebander"
    }
  
=======
>>>>>>> 4649a3aa648bf89cd4eab21f02618f2393d1d767
variable "users" {
  type        = list(string)
  default     = ["maghsood", "ghazal", "neo"]
  description = "here is the list of users"
}

variable "users_ability" {
  type = map(string)
  default = {
    "maghsood" = "earth-bander"
    "ghazal"   = "fire-bander"
    "neo"      = "air-bander"
  }
}

variable "give_neo_cloudwatch_full_access" {
  description = "Give full access to neo user on cloudwatch"
  type        = bool
  default     = false
<<<<<<< HEAD
=======
>>>>>>> 942fddf5923cc99457c24b747308104ce750bc75
>>>>>>> 4649a3aa648bf89cd4eab21f02618f2393d1d767
}