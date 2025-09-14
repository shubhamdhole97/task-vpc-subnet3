# 🌐 Terraform GCP VPC with 3 Subnets

This project provisions a **custom VPC on GCP** with **3 subnets and firewall rules**, following a **3-tier architecture** design:  

- **Web Subnet** → Public-facing web servers (HTTP/HTTPS)  
- **Auth Subnet** → Authentication servers (internal only)  
- **App/DB Subnet** → Application or database servers (private)  

---

## 📂 Project Structure

```
.
├── main.tf        # VPC, subnets, firewall rules
├── provider.tf    # GCP provider configuration
├── variables.tf   # Input variables (project_id, region, etc.)
├── versions.tf    # Terraform & provider version constraints
├── outputs.tf     # Outputs (VPC name, subnets, firewall rules)
```

---

## 🛠️ Resources Created

- **1 VPC** (`my-vpc`)  
- **3 Subnets**  
  - `web-subnet` → `10.0.1.0/24`  
  - `auth-subnet` → `10.0.2.0/24`  
  - `app-subnet` → `10.0.3.0/24`  
- **Firewall Rules**  
  - Allow `HTTP/HTTPS (80/443)` → Web subnet  
  - Allow Web → Auth (`TCP 8080`)  
  - Allow Auth → App (`TCP 3306`)  

---

## ⚡ Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) ≥ 1.5.0  
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) (`gcloud`)  
- A GCP project with **Compute Engine API enabled**  

Authenticate with GCP:  
```bash
gcloud auth application-default login
```

---

## 🚀 Usage


### 1. Initialize Terraform
```bash
terraform init
```

### 2. Review the plan
```bash
terraform plan 
```

### 3. Apply the configuration
```bash
terraform apply -auto-approve
```

### 4. Destroy resources (cleanup)
```bash
terraform destroy -auto-approve
```

---

## 📊 Outputs

- VPC name  
- Subnet names  
- Firewall rule names  

---

