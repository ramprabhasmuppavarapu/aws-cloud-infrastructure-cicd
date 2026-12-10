pipeline {
  agent any
  stages {
    stage('Build') {
      steps { sh 'docker build -t portfolio-service .' }
    }
    stage('Smoke test') {
      steps {
        sh 'docker run --rm portfolio-service python -m py_compile app.py'
      }
    }
  }
}
