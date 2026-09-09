# when using count and find modules and resources as list
# output "first_arn" {
#     value = aws_iam_user.example[0].arn
#     description = "Fetch first user arn from resource"
# }

# output "all_arn" { 
#         value = aws_iam_user.example[*].arn
#         description = "Fetch all user arn from resource"
# }

# when using for_each and find modules and resources as map

output "first_arn_map" {
    value = values(aws_iam_user.example2)[0].arn
    description = "Fetch first user arn from resource"
}

output "all_arn_map" { 
        value = values(aws_iam_user.example2)[*].arn
        description = "Fetch all user arn from resource"
}

output "upper_users" {
    value = [for name in var.aws_users : upper(name)]  
    description = "Uppercase users"
}
output "short_upper_users" {
    value = [for name in var.aws_users : upper(name) if length(name) < 4 ]  
    description = "short Uppercase users"
}

output "list_of_hero_presenter" {
    value = [for key, value in var.hero_users : "${key} has ${value} ablility"]
    description = "shows ability of each heros"
}