terraform {
  backend "s3" {
    bucket = "learning-new-s3"
    key    = "Static_Website_s3/terraform.tfstate"
    region = "ap-south-1"
  }
}