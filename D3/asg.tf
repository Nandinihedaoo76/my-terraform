resource "aws_autoscaling_group" "home_asg" {
  name = "home_asg"
  availability_zones = [ "ap-south-1a", "ap-south-1b" ]
  launch_template {
    id = aws_launch_template.home_lt.id
  }
  min_size = 1
  max_size = 3
  desired_capacity = 2
}

resource "aws_autoscaling_policy" "home_asg_policy" {
  name = "home_asg_policy"
  autoscaling_group_name = aws_autoscaling_group.home_asg.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 60
  }
}

resource "aws_autoscaling_group" "mobile_asg" {
  name = "mobile_asg"
  availability_zones = [ "ap-south-1a", "ap-south-1b" ]
  launch_template {
    id = aws_launch_template.mobile_lt.id
  }
  min_size = 1
  max_size = 3
  desired_capacity = 2
}

resource "aws_autoscaling_policy" "mobile_asg_policy" {
  name = "mobile_asg_policy"
  autoscaling_group_name = aws_autoscaling_group.mobile_asg.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 60
  }
}
resource "aws_autoscaling_group" "laptop_asg" {
  name = "laptop_asg"
  availability_zones = [ "ap-south-1a", "ap-south-1b" ]
  launch_template {
    id = aws_launch_template.laptop_lt.id
  }
  min_size = 1
  max_size = 3
  desired_capacity = 2
}

resource "aws_autoscaling_policy" "laptop_asg_policy" {
  name = "laptop_asg_policy"
  autoscaling_group_name = aws_autoscaling_group.laptop_asg.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 60
  }
}


resource "aws_autoscaling_attachment" "home_tg_attachment" {
    autoscaling_group_name = aws_autoscaling_group.home_asg.name
    lb_target_group_arn = aws_lb_target_group.home_target_group.arn
}

resource "aws_autoscaling_attachment" "laptop_tg_attachment" {
    autoscaling_group_name = aws_autoscaling_group.laptop_asg.name
    lb_target_group_arn = aws_lb_target_group.laptop_target_group.arn
    depends_on = [
        aws_autoscaling_attachment.home_tg_attachment
    ]
}

resource "aws_autoscaling_attachment" "mobile_tg_attachment" {
    autoscaling_group_name = aws_autoscaling_group.mobile_asg.name
    lb_target_group_arn = aws_lb_target_group.mobile_target_group.arn
    depends_on = [
        aws_autoscaling_attachment.laptop_tg_attachment
    ]
}
