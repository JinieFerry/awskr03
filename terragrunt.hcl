terraform {
  source = "tfr:///terraform-aws-modules/vpc/aws?version=5.5.0"
}

inputs = {
  name = "krvpc100"
  cidr = "10.0.0.0/16"

  azs = [
    "ap-northeast-2a",
    "ap-northeast-2b",
    "ap-northeast-2c",
    "ap-northeast-2d"
  ]

  public_subnets      = ["10.0.1.0/24"]
  public_subnet_names = ["krvpc01-subnet1"]

  private_subnets = [
    "10.0.3.0/24",
    "10.0.5.0/24",
    "10.0.7.0/24"
  ]

  private_subnet_names = [
    "krvpc01-subnet3",
    "krvpc01-subnet5",
    "krvpc01-subnet7"
  ]

  create_igw = true

  enable_nat_gateway = false
  single_nat_gateway = true

  tags = {
    Environment = "Production"
    ManagedBy   = "Terragrunt"
  }
}
