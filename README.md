# AWS Infrastructure as Code (Terraform + Ansible)

TerraformとAnsibleを使用して、WordPressが稼働するAWSインフラ環境をコード化・自動構築する

## 概要

以下の技術スタックでAWSインフラをコード化：

- **Terraform**: インフラストラクチャのコード化
- **Ansible**: アプリケーション設定の自動化

## 構成

```
aws-iac/
├── terraform/          # Terraform設定ファイル
│   ├── vpc/          # VPC関連リソース（module化）
│   └── *.tf         # その他のリソース定義
└── ansible/          # Ansible設定ファイル
    ├── playbook.yml  # メインプレイブック
    └── roles/        # ロール定義
```

## 環境要件

- Terraform >= 1.14.0
- Ansible >= 2.9.0
- AWS CLI設定済み（`~/.aws/credentials`）
- tfenv（Terraformバージョン管理）

## セットアップ

### 1. Terraformのインストール

```bash
# tfenvを使用してTerraformをインストール
tfenv install <version>
tfenv use <version>
```

### 2. AWSクレデンシャルの設定

```bash
# ~/.aws/credentials に設定
[default]
aws_access_key_id = YOUR_ACCESS_KEY
aws_secret_access_key = YOUR_SECRET_KEY
```

### 3. Terraformの実行

```bash
cd terraform/vpc
terraform init
terraform plan
terraform apply

cd ..
terraform init
terraform plan
terraform apply
```

### 4. Ansibleの実行

```bash
cd ansible
ansible-playbook -i aws_ec2.yml playbook.yml
```

## 補足

**WordPress環境構築のAnsibleは現在開発途中**

現在実装済みのロール：
- users: ユーザー設定
- nginx: Nginx設定
- php_fpm: PHP-FPM設定

今後実装予定：
- WordPressインストール
- WP Offload Media Lite設定