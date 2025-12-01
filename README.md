# Learning Terraform

There are three blocks i observed in .tf file
1. terraform block
2. provider block
3. resource block

each block satisfy different motive


# Running and Testing Terraform files

running terraform commands like init, apply, destroy on real aws account would take really long time as well as money. We only want to test our code if it's working fine or not.

Hence I am using LOCALSTACK here. which is an opensource tool which simulates the cloud environment locally. It dont actually create real resources but just simulates it.

It runs on http://localhost:4566 
We can use aws-cli as well by mentioning the localstack endpoint-url
i.e. aws --endpoint-url=http://localhost:4566 s3 ls

