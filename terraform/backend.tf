terraform {
  backend "s3" {
    bucket         = "example-tfstate-bucket"
    key            = "dev/terraform.tfstate"
    region         = "ap-northeast-1"
    use_lockfile   = true
    encrypt        = true
  }
}
