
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
            when {
                expression { false }
            }
            steps {
                sh 'docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --timeout 15m --scanners vuln --exit-code 1 --severity HIGH,CRITICAL novapay-backend:${BUILD_NUMBER}'
                sh 'docker run --rm -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy:latest image --timeout 15m --scanners vuln --exit-code 1 --severity HIGH,CRITICAL novapay-frontend:${BUILD_NUMBER}'
            }
        }

        stage('Integration Test') {
            steps {
                sh """
                    docker network create novapay-test-${BUILD_NUMBER}

                    docker run -d \
                    --name novapay-test-backend-${BUILD_NUMBER} \
                    --network novapay-test-${BUILD_NUMBER} \
                    --network-alias backend \
                    novapay-backend:${BUILD_NUMBER}

                    sleep 5

                    docker run --rm \
                    --network novapay-test-${BUILD_NUMBER} \
                    curlimages/curl:8.12.1 \
                    -fsS http://backend:5000/health
                """
            }
        }

        stage('DAST Security Scan') {
            steps {
                sh """
                    docker run --rm \
                    --network novapay-test-${BUILD_NUMBER} \
                    ghcr.io/zaproxy/zaproxy:stable \
                    zap-baseline.py \
                    -t http://backend:5000 \
                    -m 1 -I
                """
            }
        }

        stage('Policy Gate') {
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
                        openpolicyagent/conftest:v0.56.0 \
                        test --policy policy docker-compose.yml
                    """
                }
            }
        }
    }

    post {
        always {
            sh """
                docker rm -f novapay-test-backend-${BUILD_NUMBER} || true
                docker network rm novapay-test-${BUILD_NUMBER} || true
            """
        }

        success {
            echo 'NovaPay CI Pipeline completed successfully!'
        }

        failure {
            echo 'NovaPay CI Pipeline failed!'
        }
    }
}