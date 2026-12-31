pipeline {
    agent any

    stages {
        stage('Checkout Verification') {
            steps {
                echo 'Checking repository files...'

                sh '''
                    echo "Current workspace:"
                    pwd

                    echo "Files in repository:"
                    ls -la
                '''
            }
        }

        stage('Build') {
            steps {
                echo 'Executing build.sh from GitHub...'
                sh 'bash build.sh'
            }
        }

        stage('Test') {
            steps {
                echo 'Checking generated artifact...'
                sh 'test -f dist/build-result.txt'
                echo 'Artifact validation passed!'
            }
        }
    }

    post {
        always {
            echo 'Collecting artifacts...'

            archiveArtifacts(
                artifacts: 'dist/*.txt',
                allowEmptyArchive: true
            )
        }

        success {
            echo 'clean up done perfectly'
            echo 'Pipeline as Code is working!'
        }

        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}
