pipeline {
    agent any

    environment {
        TF_VAR_vmanage_username = 'admin'
        TF_VAR_vmanage_password = credentials('vmanage-pass')
    }

    stages {
        stage('1. Checkout NaC Repo') {
            steps {
                checkout scm
            }
        }

        stage('2. Lint SD-WAN YAML') {
            steps {
                sh 'yamllint data/sdwan.nac.yaml'
            }
        }

        stage('3. Terraform Plan (vManage Diff)') {
            steps {
                sh 'terraform init'
                sh 'terraform plan -out=tfplan'
            }
        }

        stage('4. Deploy to Catalyst SD-WAN') {
            steps {
                sh 'terraform apply -auto-approve tfplan'
            }
        }
    }
}
