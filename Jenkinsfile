pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Code opgehaald van GitHub (branch: main)...'
            }
        }
        stage('Build') {
            steps {
                echo 'Voorbereiden build voor ITM EasyDevOps...'
            }
        }
        stage('Test') {
            steps {
                echo 'Tests geslaagd (Week 6 breidt dit uit met dotnet build + security scan).'
            }
        }
    }
}
