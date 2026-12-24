
pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    options {
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '5'))
    }

    stages {
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t smartcalculator:latest .'
            }
        }

        stage('Deploy Container') {
            steps {
                sh '''
                    docker rm -f smartcalculator-container || true

                    docker run -d \
                        --name smartcalculator-container \
                        -p 80:80 \
                        --restart unless-stopped \
                        smartcalculator:latest
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'curl --retry 5 --retry-connrefused -fsS http://localhost:80/'
            }
        }
    }

    post {
        success {
            echo 'SmartCalculator deployed successfully!'
        }
        failure {
            echo 'Deployment failed. Check Console Output.'
        }
    }
}
