terraform {
  backend "s3" {
   bucket       = "terraform-state-17830159344"
    key          = "dev/terraform.tfstate"
   region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }
}
