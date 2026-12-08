# --- 1. Query All Resources in the AWS Account/Region ---

# Fetch all EC2 instances (including stopped/pending, not just running)
data "aws_instances" "all" {
  instance_state_names = ["pending", "running", "shutting-down", "stopped", "stopping"]
}

# Fetch detailed attributes (like state and tags) for every discovered instance
data "aws_instance" "details" {
  for_each    = toset(data.aws_instances.all.ids)
  instance_id = each.value
}

# Fetch all VPCs in the region
data "aws_vpcs" "all" {}

# Fetch detailed attributes (like CIDR block) for every discovered VPC
data "aws_vpc" "details" {
  for_each = toset(data.aws_vpcs.all.ids)
  id       = each.value
}

# Fetch all Security Groups in the region
data "aws_security_groups" "all" {}

# Fetch detailed attributes (like name and VPC ID) for every discovered Security Group
data "aws_security_group" "details" {
  for_each = toset(data.aws_security_groups.all.ids)
  id       = each.value
}

# Fetch all S3 buckets in the account
data "aws_s3_buckets" "all" {}

# --- 2. Output Everything ---

output "instance_count" {
  description = "Total number of EC2 instances in the region"
  value       = length(data.aws_instances.all.ids)
}

output "all_instances" {
  description = "Status, IPs, and types of all EC2 instances"
  value = {
    for id, inst in data.aws_instance.details : id => {
      state      = inst.instance_state
      type       = inst.instance_type
      public_ip  = inst.public_ip
      private_ip = inst.private_ip
      name       = lookup(inst.tags, "Name", "No Name")
    }
  }
}

output "all_vpcs" {
  description = "All VPCs and their CIDR blocks"
  value = {
    for id, vpc in data.aws_vpc.details : id => {
      cidr_block = vpc.cidr_block
      is_default = vpc.default
      state      = vpc.state
    }
  }
}

output "all_security_groups" {
  description = "All Security Groups in the region"
  value = {
    for id, sg in data.aws_security_group.details : id => {
      name   = sg.name
      vpc_id = sg.vpc_id
    }
  }
}

output "all_s3_buckets" {
  description = "List of all S3 bucket names in the AWS account"
  value       = data.aws_s3_buckets.all.names
}


output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.my-server.public_ip
}
