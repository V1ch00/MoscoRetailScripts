#!/bin/bash
SOURCE_REGION="us-east-1"
DEST_REGION="us-east-2"
LINUX_AMI_ID="ami-08e6829e013be2292"
WINDOWS_AMI_ID="ami-073ed03c725f813eb"

aws ec2 copy-image --source-region $SOURCE_REGION --region $DEST_REGION \
  --source-image-id $LINUX_AMI_ID --name "MoscoRetail-Linux-AMI-Copy"

aws ec2 copy-image --source-region $SOURCE_REGION --region $DEST_REGION \
  --source-image-id $WINDOWS_AMI_ID --name "MoscoRetail-Windows-AMI-Copy"
