terraform {
  required_providers {
    render = {
      source  = "render-oss/render"
      version = "1.7.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.6.2"
    }
  }
}

provider "render" {
  api_key  = "rnd_AJOe6e6sZ9XoOsFfopryqbWo5nRJ"
  owner_id = "tea-d26p8iggjchc73eam60g"
}

resource "random_shuffle" "region_shuffle" {
  input = var.user_provided_regions
}

resource "render_web_service" "interactive_app" {
  count = var.deployment_count

  name = format("%s-%d", var.service_name, count.index + 1)
  region = element(random_shuffle.region_shuffle.result, count.index % length(var.user_provided_regions))
  
  plan = "free"
  start_command = var.start_command
  
  runtime_source = {
    native_runtime = {
      auto_deploy   = true
      branch        = "main"
      repo_url      = var.github_repo
      build_command = "pip install -r requirements.txt"
      runtime       = "python"
    }
  }
}