pipeline {
    agent any

    triggers{
        pollSCM('H/2 * * * *')
    }

    parameters {
        string(
            name: 'APP_NAME',
            defaultValue: 'payment-service',
            description: 'Application name'
        )

        choice(
            name: 'DEPLOY_ENV',
            choices: ['development', 'staging', 'production'],
            description: 'Target environment'
        )

        booleanParam(
            name: 'RUN_TESTS',
            defaultValue: true,
            description: 'Run automated tests?'
        )
    }

    environment {
        APP_VERSION = '1.0.0'
    }

    stages {
        stage('Display Configuration') {
            steps {
                echo "Application: ${params.APP_NAME}"
                echo "Environment: ${params.DEPLOY_ENV}"
                echo "Version: ${env.APP_VERSION}"
                echo "Run tests: ${params.RUN_TESTS}"
            }
        }

        stage('Build') {
            steps {
                echo "Building ${params.APP_NAME}..."

                sh '''
                    mkdir -p dist
                    echo "Build completed successfully" > dist/build-result.txt
                '''
            }
        }

        stage('Test') {
            when {
                expression {
                    params.RUN_TESTS
                }
            }

            steps {
                echo 'Running automated tests...'

                sh 'test -f dist/build-result.txt'

                echo 'WE NEED TO CHECK THIS PASS STATEMENT!'
            }
        }

        stage('Deployment Simulation') {
            steps {
                echo "Simulating deployment of ${params.APP_NAME} to ${params.DEPLOY_ENV}"
            }
        }
    }

    post {
        always {
            archiveArtifacts(
                artifacts: 'dist/*.txt',
                allowEmptyArchive: true
            )
        }

        success {
            echo 'Pipeline completed successfully!'
        }

        failure {
            echo 'Pipeline failed!'
        }
    }
}
