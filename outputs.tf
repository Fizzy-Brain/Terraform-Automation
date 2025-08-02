output "deployment_summary" {
  description = "A map of deployed service names to their regions and URLs."
  value = {
    for service in render_web_service.interactive_app :
    service.name => "Region: ${service.region}, URL: ${service.url}"
  }
  sensitive = true
}