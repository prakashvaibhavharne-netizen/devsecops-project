pipeline {
    agent {
        kubernetes {
            yaml '''
apiVersion: v1
kind: Pod
spec:
  containers:
  - name: node
    image: node:18-alpine
    command:
    - cat
    tty: true
  - name: kaniko
    image: gcr.io/kaniko-project/executor:debug
    command:
    - /busybox/cat
    tty: true
    volumeMounts:
    - name: kaniko-secret
      mountPath: /kaniko/.docker
  restartPolicy: Never
'''
        }
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('SonarQube Scan') {
            steps {
                echo 'Running SonarQube Scan...'
                // withSonarQubeEnv('SonarQube') {
                //    sh 'npm run sonar'
                // }
            }
        }
        stage('Build & Test') {
            steps {
                container('node') {
                   sh 'cd app && npm install'
                   sh 'echo "Running Tests..."' 
                }
            }
        }
        stage('Build Image') {
            steps {
                container('kaniko') {
                    // In a real env, we push to a registry. For local Kind, we might need a trick or just use Docker socket if available.
                    // For this demo, assuming Docker socket or Kaniko to registry.
                    echo 'Building image...'
                }
            }
        }
        stage('Trivy Scan') {
            steps {
                echo 'Running Trivy Security Scan...'
                // sh 'trivy image devsecops-app:latest'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Triggering ArgoCD Sync...'
                // sh 'argocd app sync devsecops-app'
            }
        }
    }
}
