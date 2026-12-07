resource "aws_cloudwatch_log_group" "web_platform" {
  name              = var.log_group_name
  retention_in_days = var.retention_in_days


  tags = var.tags

}


resource "aws_cloudwatch_metric_alarm" "ec2_cpu" {
  alarm_name        = "web-platform-high-cpu"
  alarm_description = "Alarm when EC2 CPU utilization exceeds 80%"

  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  dimensions = {
    InstanceId = var.instance_id
  }

  treat_missing_data = "notBreaching"

  tags = var.tags
}