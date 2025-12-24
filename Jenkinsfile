pipeline {
  agent any

  environment {
    COMPOSE_FILE = "docker-compose.yml"
  }

  triggers {
    pollSCM('H/2 * * * *')
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Prepare .env from Jenkins credentials') {
      steps {
        withCredentials([
          string(credentialsId: 'MYSQL_ROOT_PASSWORD', variable: 'MYSQL_ROOT_PASSWORD'),
          string(credentialsId: 'MYSQL_PASSWORD', variable: 'MYSQL_PASSWORD')
        ]) {
          sh '''
            cat > .env <<EOL
MYSQL_ROOT_PASSWORD=${MYSQL_ROOT_PASSWORD}
MYSQL_DATABASE=attractions_db
MYSQL_USER=appuser
MYSQL_PASSWORD=${MYSQL_PASSWORD}
EOL
            echo ".env file created"
          '''
        }
      }
    }

    stage('Build images') {
      steps {
        sh 'docker compose -f ${COMPOSE_FILE} build --pull --no-cache'
      }
    }

    stage('Deploy with docker compose') {
      steps {
        sh 'docker compose -f ${COMPOSE_FILE} down --remove-orphans || true'
        sh 'docker compose -f ${COMPOSE_FILE} up -d'
      }
    }

    stage('Health check') {
      steps {
        sh 'chmod +x jenkins/healthcheck.sh || true'
        sh 'jenkins/healthcheck.sh'
      }
    }
  }

  post {
    success {
      echo "Pipeline succeeded"
    }
    failure {
      echo "Pipeline failed — fetching logs"
      sh 'docker compose -f ${COMPOSE_FILE} ps'
      sh 'docker compose -f ${COMPOSE_FILE} logs --tail=200 || true'
    }
  }
}
