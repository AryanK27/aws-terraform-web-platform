output "log_group_name" {
  value = aws_cloudwatch_log_group.web_platform.name

}

output "log_group_arn" {
  value = aws_cloudwatch_log_group.web_platform.arn

}

output "cpu_alarm_arn" {
  description = "ARN of the EC2 CPU utilization alarm"
  value       = aws_cloudwatch_metric_alarm.ec2_cpu.arn
}