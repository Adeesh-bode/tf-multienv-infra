resource "aws_s3_bucket" "fx-bucket" {
    bucket = "${var.my_env}-fx-bucket" 
    tags = {
        Name = "${var.my_env}-fx"
        Environment = "${var.my_env}"
    }
}