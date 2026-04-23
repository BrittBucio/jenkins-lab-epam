pipeline {
    agent any
    tools {
        nodejs 'node' // La herramienta que ya configuraste
        jdk 'jdk21'   // SonarQube Scanner suele requerir Java
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Code Analysis') {
            steps {
                // Esto usa la configuración que hiciste en el paso 3
                script {
                    def scannerHome = tool 'sonar-scanner'
                    withSonarQubeEnv('sonar-server') {
                        sh "${scannerHome}/bin/sonar-scanner \
                        -Dsonar.projectKey=mi-proyecto-jenkins \
                        -Dsonar.sources=. \
                        -Dsonar.language=js"
                    }
                }
            }
        }
        stage('Build Docker') {
            steps {
                sh "docker build -t mi-app-jenkins:${env.BRANCH_NAME} ."
            }
        }
    }
}
