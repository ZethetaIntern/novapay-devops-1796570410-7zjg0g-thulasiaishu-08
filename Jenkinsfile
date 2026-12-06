pipeline {
    agent any

    stages {
        stage('Source Code') {
            steps {
                echo 'NovaPay source code fetched from GitHub!'
            }
        }

        stage('Build') {
            steps {
                echo 'Build stage started!'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing stage started!'
            }
        }
    }

    post {
        success {
            echo 'NovaPay CI Pipeline completed successfully!'
        }

        failure {
            echo 'NovaPay CI Pipeline failed!'
        }
    }
}