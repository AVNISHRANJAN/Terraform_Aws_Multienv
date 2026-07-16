# Terraform AWS Multi-Environment Project

This project creates AWS infrastructure using Terraform workspaces.

It can create separate `dev` and `prod` environments from the same code.

## What This Project Creates

For each Terraform workspace, this project creates:

- EC2 instances
- S3 buckets
- DynamoDB tables

The number of resources changes by workspace:

| Workspace | EC2 Instances | S3 Buckets | DynamoDB Tables |
| --------- | ------------: | ---------: | --------------: |
| `dev`     |             2 |          1 |               1 |
| `prod`    |             3 |          2 |               2 |

If you use any other workspace name, the project falls back to the `dev` values.

## Project Structure

```text
terraform-aws-multienv/
├── main.tf
├── provider.tf
├── terraform.tf
├── variable.tf
├── outputs.tf
├── .env
├── .gitignore
└── modules/
    ├── ec2/
    ├── s3/
    └── dynamo/
```

## Prerequisites

Before using this project, install and configure:

1. Terraform
2. AWS CLI
3. An AWS account
4. AWS credentials with permission to create EC2, S3, DynamoDB, VPC security group rules, and key pairs

Check Terraform:

```bash
terraform version
```

Check AWS CLI:

```bash
aws --version
```

Check AWS login:

```bash
aws sts get-caller-identity
```

## Step 1: Go To The Project Folder

```bash
cd terraform-aws-multienv
```

## Step 2: Load Environment Variables

This project includes a `.env` file with Terraform variable values.

Load it before running Terraform:

```bash
source .env
```

The `.env` file sets:

- `TF_VAR_ami`
- `TF_VAR_instance_type`
- `TF_VAR_key_public_path`
- `AWS_REGION`
- `AWS_DEFAULT_REGION`

Terraform automatically reads variables that start with `TF_VAR_`.

## Step 3: Create An SSH Public Key

The EC2 module needs a public key file.

By default, the project expects this file:

```text
terra-automate-key.pub
```

Create a key pair if you do not already have one:

```bash
ssh-keygen -t rsa -b 4096 -f terra-automate-key
```

This creates:

```text
terra-automate-key
terra-automate-key.pub
```

Keep the private key safe. Do not commit it to Git.

## Step 4: Initialize Terraform

Run:

```bash
terraform init
```

This downloads the AWS provider and prepares the local Terraform working directory.

## Step 5: Create Or Select A Workspace

For development:

```bash
terraform workspace new dev
```

If `dev` already exists:

```bash
terraform workspace select dev
```

For production:

```bash
terraform workspace new prod
```

If `prod` already exists:

```bash
terraform workspace select prod
```

Check the active workspace:

```bash
terraform workspace show
```

## Step 6: Format And Validate

Format Terraform files:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

## Step 7: Review The Plan

Always run a plan before applying:

```bash
terraform plan
```

Read the output carefully. Terraform will show what it will create, update, or destroy.

## Step 8: Apply The Infrastructure

Only run this when you are ready to create AWS resources:

```bash
terraform apply
```

Terraform will ask for confirmation.

Type:

```text
yes
```

## Step 9: View Outputs

After apply completes, Terraform prints useful output values.

You can also run:

```bash
terraform output
```

This project outputs:

- Current workspace
- EC2 instance IDs
- EC2 public IPs
- S3 bucket names
- S3 bucket ARNs
- DynamoDB table names
- DynamoDB table ARNs

## Step 10: Switch Environments

To switch from `dev` to `prod`:

```bash
terraform workspace select prod
terraform plan
terraform apply
```

To switch back to `dev`:

```bash
terraform workspace select dev
terraform plan
terraform apply
```

Each workspace has separate Terraform state.

## Step 11: Destroy Resources

Destroy only the currently selected workspace.

Check the workspace first:

```bash
terraform workspace show
```

Destroy resources:

```bash
terraform destroy
```

Terraform will ask for confirmation.

Type:

```text
yes
```

To destroy both environments, destroy one workspace at a time:

```bash
terraform workspace select dev
terraform destroy

terraform workspace select prod
terraform destroy
```

## Important Notes

- The AWS region is set in `provider.tf` as `ap-south-1`.
- The default AMI is set in `variable.tf` and `.env`.
- The `.env` file is ignored by Git because it may contain local or secret values.
- Do not commit private keys, state files, plans, or `.tfvars` files.
- S3 bucket names must be globally unique in AWS. If bucket creation fails because the name already exists, change the bucket name pattern in `modules/s3/main.tf`.

## Common Commands

```bash
source .env
terraform init
terraform workspace new dev
terraform plan
terraform apply
terraform output
terraform destroy
```

## Troubleshooting

If Terraform cannot find your public key, check that this file exists:

```bash
ls -l terra-automate-key.pub
```

If AWS credentials are not working, run:

```bash
aws sts get-caller-identity
```

If Terraform says a workspace already exists, select it instead:

```bash
terraform workspace select dev
```

If Terraform asks for variable values, reload the `.env` file:

```bash
source .env
```
