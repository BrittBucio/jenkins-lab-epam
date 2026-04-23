pipeline {
    agent any
    tools {
        nodejs 'node' 
    }
    stages {
        stage('Install') {
            steps {
                sh 'npm install'
            }
        }
        stage('Build Docker') {
            steps {
                sh "docker build -t mi-app-jenkins:${env.BRANCH_NAME} ."
            }
        }
    }
}
