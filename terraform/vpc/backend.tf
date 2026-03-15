terraform {
  backend "s3" {
    bucket         = "example-tfstate-bucket"
    key            = "dev/vpc/terraform.tfstate"
    region         = "ap-northeast-1"
    use_lockfile   = true
    encrypt        = true
  }
}
