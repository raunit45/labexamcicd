pipeline {
    agent any
    
    environment {
        DOCKER_REGISTRY = 'your-registry.com'
        IMAGE_NAME = 'hospital-management'
        BACKEND_IMAGE = "${DOCKER_REGISTRY}/${IMAGE_NAME}-backend"
        FRONTEND_IMAGE = "${DOCKER_REGISTRY}/${IMAGE_NAME}-frontend"
        VERSION = "${env.BUILD_NUMBER}"
    }
    
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        
        stage('Build Backend') {
            steps {
                dir('backend/hospital-backend-jenkins') {
                    sh 'docker build -t ${BACKEND_IMAGE}:${VERSION} .'
                    sh 'docker build -t ${BACKEND_IMAGE}:latest .'
                }
            }
        }
        
        stage('Build Frontend') {
            steps {
                dir('frontend/hospital-frontend') {
                    sh 'docker build -t ${FRONTEND_IMAGE}:${VERSION} .'
                    sh 'docker build -t ${FRONTEND_IMAGE}:latest .'
                }
            }
        }
        
        stage('Test') {
            steps {
                sh 'docker-compose -f docker-compose.test.yml up --build --abort-on-container-exit'
            }
            post {
                always {
                    sh 'docker-compose -f docker-compose.test.yml down'
                }
            }
        }
        
        stage('Push Images') {
            when {
                branch 'main'
            }
            steps {
                sh 'docker push ${BACKEND_IMAGE}:${VERSION}'
                sh 'docker push ${BACKEND_IMAGE}:latest'
                sh 'docker push ${FRONTEND_IMAGE}:${VERSION}'
                sh 'docker push ${FRONTEND_IMAGE}:latest'
            }
        }
        
        stage('Deploy') {
            when {
                branch 'main'
            }
            steps {
                sh 'docker-compose down'
                sh 'docker-compose up -d'
            }
        }
    }
    
    post {
        always {
            cleanWs()
        }
        success {
            echo 'Pipeline executed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}
