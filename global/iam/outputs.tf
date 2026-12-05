<<<<<<< HEAD
=======
<<<<<<< HEAD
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
=======
>>>>>>> 4649a3aa648bf89cd4eab21f02618f2393d1d767
output "uppercase_user_map" {
  value       = { for user, ability in var.users_ability : upper(user) => upper(ability) }
  description = "convert user list to "
}

output "for_decleritive" {
  value = "%{for user, ablility in var.users_ability} ${user} -> ${ablility} %{endfor}"
}

output "neo_access_arn" {
  value = one(concat(
    aws_iam_policy.cloudwatch_full_access[*].policy_arn,
    aws_iam_policy.cloudwatch_read_only[*].policy_arn
    )
  )
}

output "for_directive_index_if" {
  value = <<EOF
  %{~for i, name in var.users~}
  ${name}%{if length(var.users) - 1 > i}, %{else}.
   %{endif}
  %{~endfor~}
  EOF
<<<<<<< HEAD
=======
>>>>>>> 942fddf5923cc99457c24b747308104ce750bc75
>>>>>>> 4649a3aa648bf89cd4eab21f02618f2393d1d767
}