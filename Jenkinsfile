// Default pipeline for Multibranch / SCM — same as Jenkinsfile.ci.
// Use Jenkinsfile.deploy for a separate CD job with manual approval.

pipeline {
    agent any

    environment {
        TF_VAR_vmanage_username = 'admin'
        TF_VAR_vmanage_password = credentials('vmanage-pass')
        TF_IN_AUTOMATION = 'true'
    }

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate') {
            parallel {
                stage('YAML Lint') {
                    steps {
                        sh 'yamllint data/sdwan.nac.yaml'
                    }
                }
                stage('Terraform Format') {
                    steps {
                        sh 'terraform fmt -check -recursive'
                    }
                }
            }
        }

        stage('Terraform Init & Validate') {
            steps {
                sh 'terraform init -input=false'
                sh 'terraform validate'
            }
        }

        stage('Plan') {
            steps {
                sh 'terraform plan -input=false -out=tfplan | tee plan.txt'
            }
            post {
                success {
                    archiveArtifacts artifacts: 'tfplan,plan.txt', fingerprint: true
                }
            }
        }
    }

    post {
        failure {
            echo 'CI failed — fix lint/validate/plan before deploy.'
        }
        success {
            echo 'CI passed — run Devops_NAC-Deploy (Jenkinsfile.deploy) to apply.'
        }
    }
}