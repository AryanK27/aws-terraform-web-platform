variable "log_group_name" {
  type        = string
  description = "This is the name of CloudWatch Group"
}

variable "retention_in_days" {
  type        = number
  default     = 7
  description = "This is the number of days retain CloudWatch logs"

}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "instance_id" {
  type        = string
  description = "EC2 instance ID to monitor"
}