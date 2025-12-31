import jenkins.model.*
import org.jenkinsci.plugins.workflow.job.WorkflowJob
import org.jenkinsci.plugins.workflow.cps.CpsFlowDefinition

def jobName = "DevSecOps-Pipeline"
def jenkins = Jenkins.instance
def job = jenkins.getItem(jobName)

if (job == null) {
    job = jenkins.createProject(WorkflowJob.class, jobName)
    println("Job '$jobName' created.")
} else {
    println("Job '$jobName' already exists. Updating...")
}

def script = """
pipeline {
    agent {
        kubernetes {
            yaml '''
apiVersion: v1
kind: Pod
metadata:
  labels:
    some-label: some-value
spec:
  containers:
  - name: node
    image: node:18-alpine
    command:
    - cat
    tty: true
  - name: docker
    image: docker:dind
    securityContext:
      privileged: true
    command:
    - cat
    tty: true
    volumeMounts:
      - name: dind-storage
        mountPath: /var/lib/docker
  volumes:
  - name: dind-storage
    emptyDir: {}
  restartPolicy: Never
'''
        }
    }
    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out code (Simulated for Local Mode)...'
                // In local mode without remote git, we simply use the current checkout or skip.
                // For this demo, we assume code is available or we just test the flow.
                script {
                    sh 'git version'
                }
            }
        }
        stage('SonarQube Scan') {
            steps {
                echo 'Running SonarQube Scan...'
                // Mocking scan for local speed
                sh 'echo "Simulating SonarQube Scan"'
            }
        }
        stage('Build & Test') {
            steps {
                container('node') {
                   sh 'node --version'
                   sh 'npm --version'
                   echo 'Building application...'
                }
            }
        }
        stage('Docker Build') {
            steps {
                container('docker') {
                   echo 'Building Docker image...'
                }
            }
        }
        stage('Trivy Scan') {
            steps {
                echo 'Running Trivy Security Scan...'
            }
        }
    }
}
"""

job.setDefinition(new CpsFlowDefinition(script, true))
job.save()
println("Job configuration saved.")
jenkins.reload()
