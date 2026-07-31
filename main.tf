terraform {
  required_version = ">= 1.5"
}
provider "aws" { region = "eu-west-1" }
resource "aws_s3_bucket" "site" { bucket = "team-b-site" }
resource "aws_cloudfront_distribution" "site" { enabled = true }
resource "aws_route53_record" "site" { name = "b.acme.test" type = "A" zone_id = "Z2" }
resource "aws_acm_certificate" "site" { domain_name = "b.acme.test" validation_method = "DNS" }
