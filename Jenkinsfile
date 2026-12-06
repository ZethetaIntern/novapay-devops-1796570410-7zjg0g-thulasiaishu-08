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

        stage('Docker Image Build') {
            steps {
                sh 'docker build -t novapay-backend:${BUILD_NUMBER} ./backend'
                sh 'docker build -t novapay-frontend:${BUILD_NUMBER} ./frontend'
            }
        }

        stage('Dependency Scan') {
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
                        npm audit --audit-level=high
                    """

                    sh """
                        docker run --rm \
                        -v jenkins_home:/jenkins_home \
                        -w "${nodeWorkspace}/frontend" \
                        node:22-alpine \
                        npm audit --audit-level=high
                    """
                }
            }
        }

        stage('SAST Scan') {
            steps {
                script {
                    def nodeWorkspace = env.WORKSPACE.replace(
                        '/var/jenkins_home',
                        '/jenkins_home'
                    )

                    sh """
                        docker run --rm \
                        -v jenkins_home:/jenkins_home \
                        -w "${nodeWorkspace}" \
                        semgrep/semgrep \
                        semgrep scan --config auto --error .
                    """
                }
            }
        }

        stage('Container Security Scan') {
            steps {
                sh 'docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --timeout 15m --scanners vuln --exit-code 1 --severity HIGH,CRITICAL novapay-backend:${BUILD_NUMBER}'
                sh 'docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --timeout 15m --scanners vuln --exit-code 1 --severity HIGH,CRITICAL novapay-frontend:${BUILD_NUMBER}'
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