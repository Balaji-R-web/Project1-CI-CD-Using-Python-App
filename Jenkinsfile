pipeline {

    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                    docker build \
                    -t devops-project-1:${BUILD_NUMBER} \
                    -f docker/Dockerfile .
                '''
            }
        }

        stage('Test Image') {
            steps {
                sh '''
                    docker images | grep devops-project-1
                '''
            }
        }

        stage('Deploy Kubernetes') {
            steps {
                sh '''
                    sudo kubectl apply -f k8s/namespace.yaml
                    sudo kubectl apply -f k8s/deployment.yaml
                    sudo kubectl apply -f k8s/service.yaml
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh '''
                    sudo kubectl get pods -n devops-project
                    sudo kubectl get service -n devops-project
                '''
            }
        }
    }

    post {

        success {
            echo 'Deployment completed successfully!'
        }

        failure {
            echo 'Deployment failed!'
        }
    }
}
