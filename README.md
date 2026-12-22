# Static Website Hosting on AWS with Terraform

![Terraform](https://img.shields.io/badge/Terraform-1.0%2B-7B42BC?logo=terraform&logoColor=white)
![AWS S3](https://img.shields.io/badge/AWS-S3-569A31?logo=amazons3&logoColor=white)
![CloudFront](https://img.shields.io/badge/AWS-CloudFront-FF9900?logo=amazonaws&logoColor=white)

## 🎯 Project Overview

This mini project demonstrates how to deploy a static website on AWS using Terraform. It builds a complete static website hosting solution using **S3** for storage and **CloudFront** for global content delivery.

---

## 🏗️ Architecture

```
Internet → CloudFront Distribution → S3 Bucket (Static Website)
```

### Components

| Component | Description |
|-----------|-------------|
| **S3 Bucket** | Hosts static website files (HTML, CSS, JS) |
| **CloudFront Distribution** | Global CDN for fast content delivery |
| **Public Access Configuration** | Allows public reading of website files |

---

## 📁 Project Structure

```
Static_Website_s3/
├── main.tf              # Main Terraform configuration
├── variables.tf         # Input variables
├── outputs.tf           # Output values
├── README.md            # Complete details of the project
└── www/                 # Website source files
    ├── index.html       # Main HTML page
    ├── style.css        # Stylesheet
    └── script.js        # JavaScript functionality
```

---

## 🚀 Features

### Website Features

- **Modern Responsive Design** – works on desktop and mobile
- **Dark/Light Theme Toggle** – switch between themes (preference is saved)
- **Interactive Elements** – click counter, status updates
- **AWS Branding** – professional layout showcasing AWS services
- **Animations** – smooth transitions and loading effects

### Infrastructure Features

- **S3 Static Website Hosting** – reliable file storage and serving
- **CloudFront CDN** – global content delivery with HTTPS
- **Proper MIME Types** – correct `Content-Type` headers for all files
- **Public Access** – secure public read access configuration

---

## 🛠️ Prerequisites

- [AWS CLI](https://docs.aws.amazon.com/cli/) configured with appropriate credentials
- [Terraform](https://developer.hashicorp.com/terraform/install) installed (version **1.0+**)
- An **AWS account** with sufficient permissions for:
  - S3 bucket creation and management
  - CloudFront distribution creation
  - IAM policies for S3 public access

---

## 📋 Deployment Steps

### 1. Initialize Terraform

```bash
cd Static_Website_s3
terraform init
```

### 2. Review the Plan

```bash
terraform plan
```

### 3. Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm deployment.

### 4. Access Your Website

After deployment completes, Terraform will output the CloudFront URL:

```
website_url = "https://d18761avzi471s.cloudfront.net"
```

---

## 📊 Resources Created

| Resource Type | Purpose | Count |
|---------------|---------|:-----:|
| S3 Bucket | Website hosting | 1 |
| S3 Bucket Policy | Public read access | 1 |
| S3 Objects | Website files (HTML, CSS, JS) | 3 |
| CloudFront Distribution | Global CDN | 1 |

---

## 🔧 Configuration Details

### S3 Configuration

- **Bucket naming:** auto-generated with prefix `my-static-website-`
- **Website hosting:** enabled with `index.html` as the default document
- **Public access:** configured for read-only public access
- **Content types:** proper MIME types for web files

### CloudFront Configuration

- **Origin:** S3 bucket regional domain
- **Caching:** standard web caching (1 hour default TTL)
- **HTTPS:** automatic redirect from HTTP to HTTPS
- **Global reach:** available worldwide (`PriceClass_100`)

---

## 🧹 Cleanup

To destroy all resources and avoid charges:

```bash
terraform destroy
```

Type `yes` when prompted to confirm destruction.

---

## 📚 Learning Objectives

After completing this project, you should understand:

- [x] How to configure S3 for static website hosting
- [x] Setting up CloudFront distributions
- [x] Managing S3 bucket policies and public access
- [x] Terraform file provisioning with `for_each`
- [x] Proper MIME type configuration for web assets
- [x] AWS CDN concepts and caching strategies

---

## 🔗 Useful Links

- [AWS S3 Static Website Hosting Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
- [CloudFront Documentation](https://docs.aws.amazon.com/cloudfront/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

---

## 🎉 Next Steps

Consider extending this project with:

- Custom domain name with **Route 53**
- SSL certificate with **AWS Certificate Manager (ACM)**
- **CI/CD pipeline** for automatic deployments
- **Multiple environments** (dev, staging, prod)
- Advanced CloudFront configurations (custom error pages, security headers)

> **Note:** This project uses CloudFront's default domain. For production websites, consider using a custom domain with Route 53 and ACM for SSL certificates.
