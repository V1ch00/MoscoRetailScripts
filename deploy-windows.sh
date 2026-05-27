#!/bin/bash
REGION="us-east-1"
LINUX_INSTANCE_ID=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=MoscoRetail-Linux" "Name=instance-state-name,Values=running" --query 'Reservations[0].Instances[0].InstanceId' --output text)
WINDOWS_INSTANCE_ID=$(aws ec2 describe-instances --filters "Name=tag:Name,Values=MoscoRetail-Windows" "Name=instance-state-name,Values=running" --query 'Reservations[0].Instances[0].InstanceId' --output text)

aws ec2 create-image --region $REGION --instance-id $LINUX_INSTANCE_ID \
  --name "MoscoRetail-Linux-AMI" \
  --description "Imagen de respaldo para instancia Linux MoscoRetail" --no-reboot

aws ec2 create-image --region $REGION --instance-id $WINDOWS_INSTANCE_ID \
  --name "MoscoRetail-Windows-AMI" \
  --description "Imagen de respaldo para instancia Windows MoscoRetail" --no-reboot
