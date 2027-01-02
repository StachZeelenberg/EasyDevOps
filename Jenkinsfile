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
                    $files = Get-ChildItem -Path "frontend","backend","scripts" -Recurse -Include *.cs,*.ps1 -File -ErrorAction SilentlyContinue
                    $hits = $files | Select-String -Pattern ("ghp" + "_|github_pat" + "_|authtoken\\s*=")
                    if ($hits) {
                        Write-Error "Mogelijk secret gevonden in broncode!"
                        exit 1
                    } else {
                        Write-Output "Geen hardcoded secrets gevonden in $($files.Count) bronbestanden."
                    }
                '''
            }
        }
    }
}
