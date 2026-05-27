#!/bin/bash
REGION="us-east-1"
AMI_ID=$(aws ssm get-parameters --names /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 --query 'Parameters[0].Value' --output text)
INSTANCE_TYPE="t2.micro"
KEY_NAME="vockey"
SECURITY_GROUP_ID="sg-0abc37955868b2aa6"
SUBNET_ID="subnet-01b23013354c9e7e3"
INSTANCE_NAME="MoscoRetail-Linux"

aws ec2 run-instances \
  --region $REGION \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-group-ids $SECURITY_GROUP_ID \
  --subnet-id $SUBNET_ID \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
  --user-data file://user-data-linux.sh
