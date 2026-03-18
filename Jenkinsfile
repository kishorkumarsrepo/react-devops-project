pipeline {
    agent any
    stages {
        // Removed the manual 'Clone Code' stage to avoid confusion
        
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t react-devops-app .'
            }
        }
        stage('Stop Old Container') {
            steps {
                bat 'docker stop react-container || exit 0'
                bat 'docker rm react-container || exit 0'
            }
        }
        stage('Run New Container') {
            steps {
                bat 'docker run -d --name react-container -p 3000:3000 react-devops-app'
            }
        }
    }
}
