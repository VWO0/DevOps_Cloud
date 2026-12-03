terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "web_page" {
  filename = "/tmp/lw6-web/index.html"
  content  = "<html><body><h1>Infrastructure as Code - Terraform</h1></body></html>"
}

resource "local_file" "service_config" {
  filename = "/tmp/lw6-web/service.conf"
  content  = "service_name=lw6-web\nmanaged_by=terraform\n"
}
