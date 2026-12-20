
pipeline {
    agent any

    environment {
        TF_VAR_resource_group_name = 'Sunil_RG'
        TF_VAR_location            = 'eastus'
        TF_VAR_vnet_name           = 'terraform-jenkins-vnet'
    }

    stages {
        stage('Check Jenkins Environment') {
            steps {
                sh '''
                    echo "Job Name: $JOB_NAME"
                    echo "Build Number: $BUILD_NUMBER"
                    echo "Workspace: $WORKSPACE"

                    echo "Terraform Resource Group: $TF_VAR_resource_group_name"
                    echo "Terraform Location: $TF_VAR_location"
                    echo "Terraform VNet Name: $TF_VAR_vnet_name"
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform plan -out=tfplan'
            }
        }

        stage('Terraform Apply') {
            steps {
                input message: 'Do you approve Terraform Apply?'
                sh 'terraform apply tfplan'
            }
        }
    }
}

