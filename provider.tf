provider "aws" {
 alias = "region_value1"
 region = var.region_value1 
}

provider "aws" {
  alias = "region_value2"
  region = var.region_value2
}
