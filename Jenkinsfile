pipeline {
    agent any

    // environment block 
    environment {
        // set env vars for terraform
        TF_VAR_mongo_root_password = credentials('MONGO_ROOT_PASSWORD')
        TF_VAR_mongo_express_password = credentials('MONGO_EXPRESS_PASSWORD')
    }

    stages {

        stage('Checkout') {
            steps {
                // checkout code from source control
                // scm is a special var instructing step to clone specific revision that triggered pipeline
                checkout scm
            }
        }

        stage('Build/Initialize') {
            steps {
                // sh invokes command - terraform init 
                sh 'terraform init'
            }
        }

        stage('Run/Deploy') {
            steps {
                sh 'terraform apply -input=false -auto-approve'
            }
        }

    }
}