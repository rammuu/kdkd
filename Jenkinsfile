pipeline {
  agent any
  options { timestamps(); skipDefaultCheckout(true) }

  environment {
    DEPLOY_BRANCH = "master"
    BACKEND_IMAGE = "kdkd-server"
    BACKEND_TAG   = "master-latest"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
        script {
          env.CUR_BRANCH = sh(script: "git rev-parse --abbrev-ref HEAD", returnStdout: true).trim()
        }
      }
    }

    stage('변경사항 감지') {
      steps {
        script {
          def current = sh(script: "git rev-parse HEAD", returnStdout: true).trim()

          def isMaster = (env.CUR_BRANCH == env.DEPLOY_BRANCH)
          def base = (isMaster && env.GIT_PREVIOUS_SUCCESSFUL_COMMIT?.trim())
                    ? env.GIT_PREVIOUS_SUCCESSFUL_COMMIT.trim()
                    : sh(script: "git rev-parse HEAD~1 2>/dev/null || echo ${current}", returnStdout: true).trim()

          env.DIFF_RANGE = (base == current) ? "" : "${base}..${current}"

          if (env.DIFF_RANGE) {
            env.CHANGED = sh(script: "git diff --name-only ${env.DIFF_RANGE}", returnStdout: true).trim()
          } else {
            // 최초 빌드
            env.CHANGED = sh(script: "git ls-tree -r --name-only ${current}", returnStdout: true).trim()
          }

          env.CHANGED_BACKEND   = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_BE/'                 || true", returnStdout: true).trim()
          env.CHANGED_FE_WEB    = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_FE/kdkd_web/'        || true", returnStdout: true).trim()
          env.CHANGED_FE_MOBILE = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_FE/kdkd_mobile/'     || true", returnStdout: true).trim()

          echo """Branch: ${env.CUR_BRANCH}
                  Base: ${base}
                  Current: ${current}
                  DiffRange: ${env.DIFF_RANGE ?: '(full scan)'}
                  Changed:
                  ${env.CHANGED}"""
        }
      }
    }

    stage('백엔드 - 빌드 및 테스트') {
      when { expression { return env.CHANGED_BACKEND?.trim() } }
      steps {
        dir('kdkd_BE') {
          sh """
            chmod +x gradlew || true
            ./gradlew clean test -x integrationTest
            ./gradlew bootJar
          """
          archiveArtifacts artifacts: 'build/libs/*.jar', fingerprint: true
        }
      }
    }

    stage('백엔드 - 도커 빌드') {
      when { allOf {
        expression { return env.CUR_BRANCH == env.DEPLOY_BRANCH }
        expression { return env.CHANGED_BACKEND?.trim() }
      } }
      steps {
        dir('kdkd_BE') {
              sh "docker build -t ${env.BACKEND_IMAGE}:${env.BACKEND_TAG} ."
        }
      }
    }

    stage('백엔드 - docker compose up') {
      when { allOf {
        expression { return env.CUR_BRANCH == env.DEPLOY_BRANCH }
        expression { return env.CHANGED_BACKEND?.trim() }
      } }
      steps {
        sh """
          cd /opt/kdkd/backend
          docker compose down || true
          docker compose up -d
          docker image prune -f || true
        """
      }
    }

    stage('프론트(웹) - 빌드') {
      when { expression { return env.CHANGED_FE_WEB?.trim() } }
      steps {
        dir('kdkd_FE/kdkd_web') {
          sh """
            flutter --version || true
            flutter pub get
            flutter build web --release
          """
          archiveArtifacts artifacts: 'build/web/**', fingerprint: true
        }
      }
    }

    stage('프론트(웹) - Nginx 배포') {
      when { allOf {
        expression { return env.CUR_BRANCH == env.DEPLOY_BRANCH }
        expression { return env.CHANGED_FE_WEB?.trim() }
      } }
      steps {
        sh """
          sudo rsync -az --delete kdkd_FE/kdkd_web/build/web/ /var/www/kdkd/
          sudo nginx -t && sudo systemctl reload nginx
        """
      }
    }

    stage('프론트(모바일) - 빌드') {
      when { expression { return env.CHANGED_FE_MOBILE?.trim() } }
      steps {
        dir('kdkd_FE/kdkd_mobile') {
          sh """
            flutter --version || true
            flutter pub get
            # 필요에 따라 apk/ipa 중 선택
            flutter build apk --release
          """
          archiveArtifacts artifacts: 'build/app/outputs/flutter-apk/*.apk', fingerprint: true
        }
      }
    }
  }

  post {
    success { echo "${env.CUR_BRANCH} 파이프라인 성공" }
    failure { echo "파이프라인 실패" }
    always  { cleanWs(deleteDirs: true) }
  }
}