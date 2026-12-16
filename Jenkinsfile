pipeline {
    agent any

    tools {
        maven 'Maven-3'
    }

    stages {
        stage('1. Checkout Code') {
            steps {
                script {
                    def repoUrl = ['https://github.com', 'Sumukha1605', 'Second-Assessment.git'].join('/')
                    git branch: 'main', url: repoUrl
                }
            }
        }
        stage('2. Build & Test') {
            steps {
                bat 'mvn clean test'
            }
        }
        stage('3. Build & Push Docker Image') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                    bat 'docker build -t %DOCKER_USER%/second-assessment:latest .'
                    bat 'docker login -u %DOCKER_USER% -p %DOCKER_PASS%'
                    bat 'docker push %DOCKER_USER%/second-assessment:latest'
                }
            }
        }
    }
}
