// Default entrypoint — same behavior as pipelines/medium/Jenkinsfile.
// Other demos: pipelines/simple/Jenkinsfile | pipelines/multi/Jenkinsfile.ci + .deploy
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

        stage('Deploy') {
            steps {
                timeout(time: 30, unit: 'MINUTES') {
                    input message: 'Apply this Terraform plan to vManage?', ok: 'Deploy'
                }
                sh 'terraform apply -input=false tfplan'
            }
        }
    }

    post {
        failure {
            echo 'Pipeline failed.'
        }
        success {
            echo 'Plan reviewed and deploy completed.'
        }
    }
}