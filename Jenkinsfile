pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Code opgehaald van GitHub (branch: main).'
            }
        }
        stage('Restore & Build') {
            steps {
                bat 'dotnet restore frontend/EasyDevOpsFrontend/EasyDevOpsFrontend.csproj'
                bat 'dotnet build frontend/EasyDevOpsFrontend/EasyDevOpsFrontend.csproj --configuration Release --no-restore'
            }
        }
        stage('Run / Smoke Test') {
            steps {
                bat 'dotnet run --project frontend/EasyDevOpsFrontend/EasyDevOpsFrontend.csproj --no-build --configuration Release'
            }
        }
        stage('Security Test') {
            steps {
                echo 'Controle op kwetsbare NuGet-packages en verboden hardcoded secrets...'
                bat 'dotnet list frontend/EasyDevOpsFrontend/EasyDevOpsFrontend.csproj package --vulnerable'
                powershell '''
                    $hits = Select-String -Path "*.cs","*.ps1","Jenkinsfile" -Pattern "ghp_|github_pat_|authtoken\\s*=" -ErrorAction SilentlyContinue
                    if ($hits) {
                        Write-Error "Mogelijk secret gevonden in broncode!"
                        exit 1
                    } else {
                        Write-Output "Geen hardcoded secrets gevonden."
                    }
                '''
            }
        }
    }
}
