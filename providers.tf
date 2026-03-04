terraform {
  backend "s3" {}
  required_version = "~> 1.0"  ##0.13.1

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"     ##5.89.0
    }
    archive = {
      source  = "hashicorp/archive"
      version = ">= 2.6.0"
    }
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
    Environment = var.env
    ComponentID = var.component_id
    Component = var.component
    ProductLine = var.product_line
    BusinessArea = var.business_area
    BusinessProduct = var.business_product
    Owner = var.owner
    SubcomponentId = var.subcomponent_id
    Subcomponent = var.subcomponent
    Terraform = true
    }
  }  
}