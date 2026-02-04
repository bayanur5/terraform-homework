provider "aws" {
  region = "us-east-1"
}

resource "aws_iam_user" "jenny" {
  name = "jenny"
}

resource "aws_iam_user" "rose" {
  name = "rose"
  depends_on = [aws_iam_user.jenny]
}

resource "aws_iam_user" "jihyo" {
  name = "jihyo"
  depends_on = [aws_iam_user.jenny]
}

resource "aws_iam_user" "lisa" {
  name = "lisa"
  depends_on = [
    aws_iam_user.rose,
    aws_iam_user.jihyo,
  ]
}

resource "aws_iam_user" "jisoo" {
  name = "jisoo"
  depends_on = [aws_iam_user.lisa]
}
  
resource "aws_iam_user" "sana" {
  name = "sana"
  depends_on = [
    aws_iam_user.jenny,
    aws_iam_user.jihyo,
    aws_iam_user.jisoo
  ]
}

resource "aws_iam_user" "miyeon7" {
 name = "miyeon"
}


resource "aws_iam_user" "mina" {
 name = "mina"
}

#terraform import aws_iam_user.miyeon miyeon
#terraform import aws_iam_user.mina mina