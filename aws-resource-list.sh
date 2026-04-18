#!/bin/bash


#This script will list all the resource in the AWS account
#Author: Nishan Rai
#Version: v0.0.2
#
#Following are the supported AWS services by the script
#1. EC2
#2. S3
#3. RDS
#4. DynamoDB
#5. EBS
#6. Lambda
#7. CloudFront
#8. CloudWatch
#9. SNS
#10. SQS
#11. Route53
#12. VPC
#13. CloudFormation
#14. IAM
#
#Usage: ./aws-resource-list.sh <region> <service_name>
#Example: ./aws-resource-list.sh us-east-1 ec2

#Check if the required number of arguments are passed

if [ $# -ne 2 ]; then
	echo "Usage: ./aws-resource-list.sh <aws_region> <aws_service>"
	echo "Example: ./aws-resource-list.sh us-east-1 ec2"
	echo "Supported services: ec2 s3 rds dynamodb ebs lambda cloudfront cloudwatch sns sqs route53 vpc cloudformation iam"
	exit 1
fi

#Assign the arguments to variables and convert the service to lowercase
aws_region=$1
aws_service=$(echo "$2" | tr '[:upper:]' '[:lower:]')

#check if the CLI is installed
if ! command -v aws &> /dev/null; then
	echo "AWS CLI is not installed. Please install the AWS CLI and try again."
	exit 1
fi

#Check if the AWS CLI is configured
if ! aws sts get-caller-identity --output text >/dev/null 2>&1; then
	echo "AWS CLI credentials are not configured or are invalid. Please run 'aws configure' or use a valid IAM role/profile."
	exit 1
fi

#List the resources based on the service
case $aws_service in
	ec2)
		echo "Listing EC2 Instances in $aws_region"
		aws ec2 describe-instances --region "$aws_region"
		;;
	rds)
		echo "Listing RDS Instances in $aws_region"
		aws rds describe-db-instances --region "$aws_region"
		;;
	s3)
		echo "Listing S3 Buckets in $aws_region"
		aws s3api list-buckets --region "$aws_region"
		;;
	cloudfront)
		echo "Listing cloudfront Distributions in $aws_region"
		aws cloudfront list-distributions --region "$aws_region"
		;;
	vpc)
		echo "Listing VPCs in $aws_region"
		aws ec2 describe-vpcs --region "$aws_region"
		;;
	iam)
		echo "Listing IAM users in $aws_region"
		aws iam list-users --region "$aws_region"
		;;
	route53)
		echo "Listing Route53 Hosted Zones in $aws_region"
		aws route53 list-hosted-zones --region "$aws_region"
		;;
	cloudwatch)
		echo "Listing CloudWatch Alarms in $aws_region"
		aws cloudwatch describe-alarms --region "$aws_region"
		;;
	cloudformation)
		echo "Listing CloudFormation Stacks in $aws_region"
		aws cloudformation describe-stacks --region "$aws_region"
		;;
	lambda)
		echo "Listing Lambda Functions in $aws_region"
		aws lambda list-functions --region "$aws_region"
		;;
	sns)
		echo "Listing SNS Topics in $aws_region"
		aws sns list-topics --region "$aws_region"
		;;
	sqs)
		echo "Listing SQS Queues in $aws_region"
		aws sqs list-queues --region "$aws_region"
		;;
	dynamodb)
		echo "Listing DynamoDB Tables in $aws_region"
		aws dynamodb list-tables --region "$aws_region"
		;;
	ebs)
		echo "Listing EBS Volumes in $aws_region"
		aws ec2 describe-volumes --region "$aws_region"
		;;
	*)
		echo "Invalid service: $aws_service"
		echo "Supported services: ec2 s3 rds dynamodb ebs lambda cloudfront cloudwatch sns sqs route53 vpc cloudformation iam"
		exit 1
		;;
esac	       
