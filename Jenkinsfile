
pipeline {
    agent {
        label 'docker'
    }

    environment {
        REGISTRY = 'localhost:5000'
        IMAGE_NAME = 'aditi-app'
    }

    stages {
        stage('1. Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('2. Verify Environment') {
            steps {
                sh '''
                    set -eu
                    echo "Checking Python..."
                    python3 --version

                    echo "Checking Docker..."
                    docker version
                '''
            }
        }

        stage('3. Application Build & Test') {
            steps {
                sh '''
                    set -eu
                    echo "Running application..."
                    python3 aditi.py
                    echo "Application test completed."
                '''
            }
        }

        stage('4. Build & Tag Docker Image') {
            steps {
                sh '''
                    set -eu

                    docker build \
                      -t "$REGISTRY/$IMAGE_NAME:$BUILD_NUMBER" \
                      -t "$REGISTRY/$IMAGE_NAME:latest" .
                '''
            }
        }

        stage('5. Push Image to Registry') {
            steps {
                sh '''
                    set -eu

                    docker push "$REGISTRY/$IMAGE_NAME:$BUILD_NUMBER"
                    docker push "$REGISTRY/$IMAGE_NAME:latest"
                '''
            }
        }

        stage('6. Verify Published Image') {
            steps {
                sh '''
                    set -eu

                    docker pull "$REGISTRY/$IMAGE_NAME:$BUILD_NUMBER"

                    echo "Published image:"
                    docker images "$REGISTRY/$IMAGE_NAME"
                '''
            }
        }
    }

    post {
        success {
            echo "SUCCESS: ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}"
        }

        failure {
            echo "Pipeline failed. Check the Console Output."
        }
    }
}
