pipeline {                                      //declaration that jenkins declarative pipeline
    agent any

    parameters {
        choice(name: 'ACTION', choices: ['apply', 'destroy'], description: 'Terraform action')
    }

    environment {
        AWS_ACCESS_KEY_ID     = credentials('AWS_ACCESS_KEY_ID')       //stored in Jenkins credentials
        AWS_SECRET_ACCESS_KEY = credentials('AWS_SECRET_ACCESS_KEY')
        AWS_DEFAULT_REGION    = 'ap-southeast-2'
    }

    stages {
        stage('Checkout Code') {                //stage name
            steps {
                checkout scm                    //pulls the repo that holds this Jenkinsfile
            }
        }

        stage('Terraform Initialization') {     //stage name
            steps {
                dir('terraform') {
                    sh 'terraform init'         //downloads providers and modules
                }
            }
        }

        stage('Terraform Validation') {         //stage name
            steps {
                dir('terraform') {              //it runs terraform validation and checks if all required arguments are provided
                    sh 'terraform validate'
                }
            }
        }

        stage('Infrastructure Checks') {        //stage name
            steps {
                dir('terraform') {              //running terraform plan in terraform directory
                    sh "terraform plan ${params.ACTION == 'destroy' ? '-destroy' : ''}"   //shows the execution plan
                }
                input(message: "Approve to proceed with ${params.ACTION}?", ok: "Proceed")
            }
        }

        stage('Create/Destroy EKS cluster') {   //stage name
            steps {
                dir('terraform') {              //executes terraform apply or destroy based on the parameter
                    sh "terraform ${params.ACTION} --auto-approve"   //apply provisions the infrastructure, destroy deletes it
                }
            }
        }
    }                                           //pipeline ending
}
