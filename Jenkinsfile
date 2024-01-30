pipeline {
    agent any
    environment{
        DEPLOY_ARN_KEY = "devghana_DEPLOY_ARN"
        DEPLOY_ARN = sh(returnStdout: true, script: "echo \$$DEPLOY_ARN_KEY")
        EKS_ROLE_SESSION_NAME = "eks-role-devghana"

    }
    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', credentialsId: 'bitbucket-auth-new', url: 'https://VincentTetteh@bitbucket.org/solv-generalisation/solv-gh-ingress-nginx.git'
            }
        }
        stage('Create ingress-nginx') {
            steps {
                    sh '''
                        tempCred=$(aws sts assume-role --role-arn $DEPLOY_ARN --role-session-name $EKS_ROLE_SESSION_NAME)
                        access_key=`echo $tempCred | jq -r .Credentials.AccessKeyId`
                        secret_key=`echo $tempCred | jq -r .Credentials.SecretAccessKey`
                        session=`echo $tempCred | jq -r .Credentials.SessionToken`
                        export AWS_ACCESS_KEY_ID=${access_key}
                        export AWS_SECRET_ACCESS_KEY=${secret_key}
                        export AWS_SESSION_TOKEN=${session}
                        export AWS_DEFAULT_REGION="eu-west-1"
                        aws sts get-caller-identity
                        terraform init
                        terraform fmt
                        terraform validate
                        terraform destroy --auto-approve
                    '''
                }
        }
    }
}