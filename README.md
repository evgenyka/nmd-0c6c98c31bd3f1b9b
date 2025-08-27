# AWS MGN Network Migration Terraform Infrastructure

## Prerequisites

Before you begin, make sure you have the required tools installed:

```sh
# Install Terraform (version 1.0 or later recommended)
# macOS with Homebrew:
brew install terraform

# Or download from: https://www.terraform.io/downloads

# Install AWS CLI and configure credentials from: https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
aws configure
```

Ensure you have appropriate AWS credentials configured with permissions to:
- Create and manage VPCs, subnets, security groups
- Create and manage Transit Gateway and attachments
- Apply tags to AWS resources
- Manage network ACLs and routing tables

## Project Blueprint

This project is a modular, schema-driven Terraform solution for defining and deploying network infrastructure (VPCs, NACLs, Security Groups) using environment-specific, generated configuration files. The project uses AWS AI/ML Services. You must verify responses.
See the AWS Responsible AI Policy:
https://aws.amazon.com/ai/responsible-ai/policy/

### Key Components

#### 1. **Hub and Spoke Network Architecture**
- **Transit Gateway Hub**: Central routing point connecting all VPC segments
- **Multiple VPC Spokes**: Network segments for different workload types
- **Centralized Traffic Control**: Inspection, outbound, and inbound VPCs for traffic filtering

#### 2. **Network Segments Configuration**
The infrastructure creates VPC segments

#### 3. **Security Configuration**
- **Comprehensive Security Groups**: Pre-configured rules for different network segments
- **Network Definitions**: CIDR block definitions for consistent referencing
- **Rule Templates**: Modular security rules supporting ingress/egress traffic control

#### 4. **AWS MGN Integration**
- **Automatic Tagging**: All resources tagged with MGN definition and execution IDs
- **Migration Tracking**: Resources tagged for AWS Application Migration Service tracking
- **Execution Context**: Unique execution ID for deployment correlation

#### 5. **Terraform Reusable Modules**
```
modules
└── networking/          # Networking modules
    ├── hub/             # Hub configuration for Hub and Spoke Network Architecture
    ├── spokes/          # Spokes configuration for Hub and Spoke Network Architecture
└── security/            # Security configurations
└── vpc/                 # VPC configurations
└── workload-vpc/        # VPC configurations for Isolated VPC Network Architecture
```


## Example Flow

1. **Initialize Terraform:**
   ```sh
   terraform init
   ```

2. **Review the planned changes:**
   ```sh
   terraform plan
   ```

3. **Deploy the infrastructure:**
   ```sh
   terraform apply
   ```

4. **Verify deployment:**
   ```sh
   # Check Transit Gateway status
   aws ec2 describe-transit-gateways --region <MY_REGION>
   
   # List created VPCs
   aws ec2 describe-vpcs --region <MY_REGION> --filters "Name=tag:CreatedBy,Values=AWSApplicationMigrationService"
   ```

### Directory Structure

```
.
├── main.tf                    # Main Terraform configuration
├── modules/                   # Reusable Terraform modules
└── network-segments/          # Individual network segment configurations
    ├── segment1/
    │   ├── main.tf            # Segment Terraform code
    │   ├── variables.tf       # Segment variable definition
    │   ├── terraform.tfvars   # Segment variable values used for segment only deployment
    │   └── outputs.tf         # Segment output configuration
    │   └── versions.tf        # Segment providers configuration
    ├── segment2/
    ├── segment3/
    ├── ../
```

## Security Best Practices

The project implements several security best practices:

1. **VPC Flow Logs**
   - Configurable through the `flowLogs` property
   - Supports both CloudWatch and S3 destinations
   - Helps with network monitoring and security analysis

2. **Default Security Group Restriction**
   - Optional `restrictDefaultSecurityGroup` property
   - Prevents accidental exposure through default security group
   - Forces explicit security group configuration

3. **Private Subnets by Default**
   - All subnets are private unless explicitly configured as public
   - Enhanced security for sensitive workloads

4. **Naming Conventions**
   - Enforced through the NamingConventionAspect
   - Configurable patterns (prefix, suffix, contains)
   - Helps maintain consistent resource naming

5. **Environment Isolation**
   - Separate configurations for different environments
   - Support for different AWS accounts and regions
   - Environment-specific tagging

6. **Version Control**
   - Configuration version validation
   - Ensures compatibility between infrastructure and configurations
   - Prevents deployment with incompatible versions
   
## Useful Commands

* `terraform init`          Initialize Terraform working directory
* `terraform plan`          Show execution plan
* `terraform apply`         Apply the Terraform configuration
* `terraform destroy`       Destroy the Terraform-managed infrastructure
* `terraform validate`      Validate the Terraform configuration
* `terraform fmt`           Format Terraform configuration files
* `terraform state list`    List resources in Terraform state
* `terraform output`        Display output values
* `terraform refresh`       Update Terraform state to match real resources

