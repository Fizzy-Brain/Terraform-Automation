variable "github_repo" {
  description = "Enter the full GitHub repository URL to deploy"
  type        = string
}

variable "service_name" {
  description = "Enter a base name for the service (a number will be appended)"
  type        = string
}

variable "start_command" {
  description = "Enter the command to start your application (e.g., 'gunicorn app:app')"
  type        = string
}

variable "deployment_count" {
  description = "How many copies of the service do you want to deploy?"
  type        = number
}

variable "user_provided_regions" {
  description = "Enter a list of desired regions from: oregon, frankfurt, ohio, singapore"
  type        = list(string)
}