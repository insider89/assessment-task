module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "mugglepay-vpc"
  cidr = "192.168.0.0/16"

  azs             = ["us-east-2a", "us-east-2b"]
  private_subnets = ["192.168.1.0/24", "192.168.2.0/24"]
  public_subnets  = ["192.168.101.0/24", "192.168.102.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true
}