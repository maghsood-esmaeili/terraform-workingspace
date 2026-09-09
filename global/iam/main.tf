provider "aws" {
    region = "us-east-1"
}


# use count to loop through user list ...
resource "aws_iam_user" "example" { 
    name = var.aws_users[count.index]
    count = length(var.aws_users)
}
# use for_each to loop through user list ...
resource "aws_iam_user" "example2" {
    for_each = toset(var.aws_users)
    name = each.value 
}

