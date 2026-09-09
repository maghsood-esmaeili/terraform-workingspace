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
  
}