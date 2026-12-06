pipeline {
    agent any

    stages {
        stage('Source Code') {
            steps {
                echo 'NovaPay source code fetched from GitHub!'
            }
        }

        stage('Backend Test') {
            steps {
                script {
                    def nodeWorkspace = env.WORKSPACE.replace(
                        '/var/jenkins_home',
                        '/jenkins_home'
                    )

                    sh """
                        docker run --rm \
                        -v jenkins_home:/jenkins_home \
                        -w "${nodeWorkspace}/backend" \
                        node:22-alpine \
                        sh -c 'npm ci && npm test'
                    """
                }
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