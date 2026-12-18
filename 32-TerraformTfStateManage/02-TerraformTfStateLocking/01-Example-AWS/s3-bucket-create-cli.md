## Create S3 Bucket

aws s3api create-bucket --bucket terraform-tfstate-manage-check --region us-east-2 --create-bucket-configuration LocationConstraint=us-east-2

## Check Content of S3 Bucket

aws s3api list-objects-v2 --bucket terraform-tfstate-manage-check --region us-east-2

## Make Empty S3 Bucket

aws s3 rm s3://terraform-tfstate-manage-check --recursive --region us-east-2

## Delete S3 Bucket

aws s3api delete-bucket --bucket terraform-tfstate-manage-check --region us-east-2