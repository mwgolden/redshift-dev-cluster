data "aws_iam_policy_document" "redshift_assume_role" {
  statement {
    effect = "Allow"
    actions = [ "sts:AssumeRole" ]
    principals {
      type = "Service"
      identifiers = [ "redshift.amazonaws.com" ]
    }
  }
}

resource "aws_iam_role" "redshift_role" {
  name = "redshift_dev_assume_role"
  assume_role_policy = data.aws_iam_policy_document.redshift_assume_role.json
}

resource "aws_iam_role_policy_attachment" "attach_redshift_s3_policy" {
  role = aws_iam_role.redshift_role.name
  policy_arn =  "arn:aws:iam::aws:policy/AmazonRedshiftAllCommandsFullAccess"
}