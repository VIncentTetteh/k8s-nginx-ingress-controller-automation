pipeline {
    agent any

    parameters {
        string(name: 'DEPLOY', defaultValue: 'no', description: 'Set to "yes" to apply Terraform changes')
        string(name: 'DESTROY', defaultValue: 'no', description: 'Set to "yes" to destroy Terraform changes')
    }

    environment {
        TF_TOKEN_app_terraform_io = credentials('TF_API_TOKEN') 
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: 'dev-private', url: 'git@github.com:scv-solv-gh/ingress-controller.git'
            }
        }

        stage('Setup Terraform') {
            steps {
                sh '''
                    terraform --version
                    export AWS_DEFAULT_REGION="eu-west-1"
                    terraform init --reconfigure
                    export AWS_DEFAULT_REGION="eu-west-1"
                '''
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            when {
                expression { params.DEPLOY == 'yes' } 
            }
            steps {
                sh 'terraform apply -auto-approve tfplan'
            }
        }

        stage('Terraform Destroy'){
            when {
                expression { params.DESTROY == 'yes'}
            }
            steps {
                sh 'terraform destroy -auto-approve'
            }
        }
    }
}