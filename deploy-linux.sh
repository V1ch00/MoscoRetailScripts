#!/bin/bash
REGION="us-east-1"
AMI_ID=$(aws ec2 describe-images --owners amazon \
  --filters "Name=name,Values=Windows_Server-2019-English-Full-Base-*" "Name=state,Values=available" \
  --query 'sort_by(Images, &CreationDate)[-1].ImageId' --output text)
INSTANCE_TYPE="t2.micro"
KEY_NAME="vockey"
SECURITY_GROUP_ID="sg-0abc37955868b2aa6"
SUBNET_ID="subnet-067991baa8d047f9f"
INSTANCE_NAME="MoscoRetail-Windows"

aws ec2 run-instances \
  --region $REGION \
  --image-id $AMI_ID \
  --instance-type $INSTANCE_TYPE \
  --key-name $KEY_NAME \
  --security-group-ids $SECURITY_GROUP_ID \
  --subnet-id $SUBNET_ID \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]"
