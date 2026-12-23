variable "app_enabled" {
  description = "Turn the app on. Off by default because it costs money while running"
  type        = bool
  default     = false
}

variable "database_enabled" {
  description = "Turn the database on. Off by default because it costs money while running"
  type        = bool
  default     = false
}
