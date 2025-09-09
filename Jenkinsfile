// ── flutter & android sdk 간단 셋업 함수 ──
def f(envDir) {
  sh """
    set -e
    export FLUTTER_HOME='${envDir}/.flutter'
    export ANDROID_SDK_ROOT='${envDir}/.android-sdk'
    export PATH="\$FLUTTER_HOME/bin:\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:\$ANDROID_SDK_ROOT/platform-tools:\$PATH"

    (which git >/dev/null 2>&1)   || (apt-get update && apt-get install -y git)
    (which curl >/dev/null 2>&1)  || (apt-get update && apt-get install -y curl)
    (which unzip >/dev/null 2>&1) || (apt-get update && apt-get install -y unzip)

    if [ ! -x "\$FLUTTER_HOME/bin/flutter" ]; then
      rm -rf "\$FLUTTER_HOME"
      git clone --depth=1 -b stable https://github.com/flutter/flutter "\$FLUTTER_HOME"
    fi
    "\$FLUTTER_HOME/bin/flutter" config --enable-web

    mkdir -p "\$ANDROID_SDK_ROOT"
    if [ ! -d "\$ANDROID_SDK_ROOT/cmdline-tools/latest" ]; then
      tmpzip=\$(mktemp /tmp/cmdtools.XXXXXX.zip)
      curl -L -o "\$tmpzip" https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
      mkdir -p "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
      unzip -q "\$tmpzip" -d "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
      rm -f "\$tmpzip"
      mkdir -p "\$ANDROID_SDK_ROOT/cmdline-tools/latest"
      cp -r "\$ANDROID_SDK_ROOT/cmdline-tools/_dl/cmdline-tools/"* "\$ANDROID_SDK_ROOT/cmdline-tools/latest/" || true
      rm -rf "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
    fi

    yes | sdkmanager --licenses >/dev/null 2>&1 || true
    sdkmanager --install "platform-tools" "platforms;android-34" "build-tools;34.0.0" >/dev/null || true

    "\$FLUTTER_HOME/bin/flutter" doctor || true
  """
  env.FLUTTER_HOME = "${envDir}/.flutter"
  env.ANDROID_SDK_ROOT = "${envDir}/.android-sdk"
  env.PATH = "${env.FLUTTER_HOME}/bin:${env.ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${env.ANDROID_SDK_ROOT}/platform-tools:${env.PATH}"
}

pipeline {
  agent any
  tools { jdk 'jdk17' }
  options { timestamps(); skipDefaultCheckout(true) }

  environment {
    DEPLOY_BRANCH = "master"
    APP_DIR   = "/opt/kdkd/backend"
    APP_JAR   = "/opt/kdkd/backend/app.jar"
    APP_PORT  = "8080"
    LOG_FILE  = "/var/log/kdkd/backend.log"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
        script {
          def guess = sh(script: '''
            git symbolic-ref --short -q HEAD 2>/dev/null || \
            (git branch -r --contains HEAD | sed -n "1{s#.*/##;p}") || \
            echo HEAD
          ''', returnStdout: true).trim()
          env.CUR_BRANCH = guess.replaceFirst(/^origin\\//,'').replaceFirst(/^refs\\/heads\\//,'')
          echo "Detected branch: ${env.CUR_BRANCH}"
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
            env.CHANGED = sh(script: "git ls-tree -r --name-only ${current}", returnStdout: true).trim()
          }

          env.CHANGED_BACKEND   = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_BE/'             || true", returnStdout: true).trim()
          env.CHANGED_FE_WEB    = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_FE/kdkd_web/'    || true", returnStdout: true).trim()
          env.CHANGED_FE_MOBILE = sh(script: "echo \"$CHANGED\" | grep -E '^kdkd_FE/kdkd_mobile/' || true", returnStdout: true).trim()

          def nonInfraChanged = sh(
            script: '''echo "$CHANGED" | grep -Ev '^(Jenkinsfile|\\.gitlab-ci\\.yml|README(\\.md)?|docs/|\\.github/|\\.gitignore)$' || true''',
            returnStdout: true
          ).trim()
          env.FORCE_ALL = nonInfraChanged ? "false" : "true"

          echo """[DEBUG]
Branch     : ${env.CUR_BRANCH} (Deploy=${env.DEPLOY_BRANCH})
Changed    :
${env.CHANGED}

Flags -> BE:${env.CHANGED_BACKEND?'Y':'N'} FE_WEB:${env.CHANGED_FE_WEB?'Y':'N'} FE_MOBILE:${env.CHANGED_FE_MOBILE?'Y':'N'}
FORCE_ALL : ${env.FORCE_ALL}
"""
        }
      }
    }

    stage('백엔드 - 빌드') {
      when { anyOf { expression { return env.CHANGED_BACKEND?.trim() }; expression { return env.FORCE_ALL == 'true' } } }
      steps {
        dir('kdkd_BE') {
          sh """
            chmod +x gradlew || true
            ./gradlew clean bootJar -x test
          """
          archiveArtifacts artifacts: 'build/libs/*.jar', fingerprint: true
        }
      }
    }

    stage('백엔드 - 배포') {
      when {
        allOf {
          expression { return env.CUR_BRANCH == env.DEPLOY_BRANCH }
          anyOf {
            expression { return env.CHANGED_BACKEND?.trim() }
            expression { return env.FORCE_ALL == 'true' }
          }
        }
      }
      steps {
        sh """
          set -e

          JAR_SRC=\$(ls kdkd_BE/build/libs/*.jar | head -n1)

          if command -v sudo >/dev/null 2>&1 && [ -w /opt ] ; then
            SUDO="sudo"
            APP_DIR="/opt/kdkd/backend"
            APP_JAR="\${APP_DIR}/app.jar"
            USE_PID="false"
          else
            SUDO=""
            APP_DIR="${WORKSPACE}/_deploy/backend"
            APP_JAR="\${APP_DIR}/app.jar"
            USE_PID="true"
          fi

          echo "[deploy] target=\$APP_JAR (sudo=\${SUDO:-no}, pidfile=\$USE_PID)"

          \$SUDO mkdir -p "\$APP_DIR"
          if command -v install >/dev/null 2>&1 ; then
            \$SUDO install -m 644 "\$JAR_SRC" "\$APP_JAR"
          else
            \$SUDO cp -f "\$JAR_SRC" "\$APP_JAR"
            \$SUDO chmod 644 "\$APP_JAR" || true
          fi

          if [ "\$USE_PID" = "true" ]; then
            PIDFILE="\$APP_DIR/app.pid"
            if [ -f "\$PIDFILE" ] && kill -0 \$(cat "\$PIDFILE") 2>/dev/null; then
              echo "[deploy] stopping old pid \$(cat "\$PIDFILE")"
              kill \$(cat "\$PIDFILE") || true
              for i in 1 2 3 4 5 6 7 8 9 10; do
                kill -0 \$(cat "\$PIDFILE") 2>/dev/null || break
                sleep 1
              done
            fi
          else
            (\$SUDO pkill -f "java -jar \$APP_JAR" || true)
            (\$SUDO fuser -k 8080/tcp || true)
          fi

          LOG_DIR="${WORKSPACE}/_deploy/logs"
          mkdir -p "\$LOG_DIR"
          if [ "\$USE_PID" = "true" ]; then
            nohup bash -lc "JAVA_HOME=\${JAVA_HOME} PATH=\${JAVA_HOME}/bin:\$PATH java -jar '\$APP_JAR'" >> "\$LOG_DIR/backend.log" 2>&1 &
            echo \$! > "\$APP_DIR/app.pid"
          else
            nohup bash -lc "JAVA_HOME=\${JAVA_HOME} PATH=\${JAVA_HOME}/bin:\$PATH java -jar '\$APP_JAR'" >> "\$LOG_DIR/backend.log" 2>&1 &
          fi

          sleep 2
          pgrep -f "java -jar \$APP_JAR" >/dev/null && echo "[deploy] backend started." || (echo "[deploy] start failed" && exit 1)
        """
      }
    }

    stage('프론트엔드 웹 - 빌드') {
      when { anyOf {
        expression { return env.CHANGED_FE_WEB?.trim() }
        expression { return env.FORCE_ALL == 'true' }
      } }
      steps {
        dir('kdkd_FE/kdkd_web') {
          script { f(env.WORKSPACE) }
          sh '''
            set -e
            echo "[web] PWD=$(pwd)"
            echo "[web] ls -la (depth=1)"; ls -la || true
            echo "[web] tree (depth=2)"; find . -maxdepth 2 -type d -print || true
            echo "[web] find pubspec.yaml (depth=5)"; find . -maxdepth 5 -type f -name pubspec.yaml -print || true

            MODULE_DIR="$( if [ -f pubspec.yaml ]; then echo .; \
                          else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"

            if [ -z "$MODULE_DIR" ]; then
              echo "[web][WARN] pubspec.yaml not found → skip web build."
              exit 0
            fi

            echo "[web] module dir: $MODULE_DIR"
            cd "$MODULE_DIR"

            flutter --version
            flutter pub get
            flutter build web --release
          '''
          script {
            def hasOut = sh(script: '''
              set -e
              MODDIR="$( if [ -f pubspec.yaml ]; then echo .; \
                        else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"
              [ -n "$MODDIR" ] && [ -d "$MODDIR/build/web" ] && echo yes || echo no
            ''', returnStdout: true).trim()
            if (hasOut == 'yes') {
              def outDir = sh(script: '''
                set -e
                MODDIR="$( if [ -f pubspec.yaml ]; then echo .; \
                          else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"
                echo "$MODDIR/build/web"
              ''', returnStdout: true).trim()
              env.WEB_OUTDIR = outDir
              archiveArtifacts artifacts: "${outDir}/**", fingerprint: true
            } else {
              echo "[web] no build output to archive (skipped)."
              env.WEB_OUTDIR = ''
            }
          }
        }
      }
    }

    stage('프론트엔드 웹 - Nginx 배포') {
      when {
        allOf {
          expression { return env.CUR_BRANCH == env.DEPLOY_BRANCH }
          anyOf {
            expression { return env.CHANGED_FE_WEB?.trim() }
            expression { return env.FORCE_ALL == 'true' }
          }
        }
      }
      steps {
        sh '''
          set -e
          OUTDIR="${WEB_OUTDIR:-kdkd_FE/kdkd_web/build/web}"
          if [ ! -d "$OUTDIR" ]; then
            echo "[web][WARN] build dir not found: $OUTDIR → skip deploy."
            exit 0
          fi

          if command -v sudo >/dev/null 2>&1 && [ -w /var/www ] ; then
            echo "[web] deploying with sudo to /var/www/kdkd/"
            sudo rsync -az --delete "$OUTDIR/" /var/www/kdkd/
            sudo nginx -t && sudo systemctl reload nginx
          else
            echo "[web] sudo unavailable → workspace fallback"
            mkdir -p "${WORKSPACE}/_deploy/web"
            rsync -az --delete "$OUTDIR/" "${WORKSPACE}/_deploy/web/"
            echo "[web] served output at: ${WORKSPACE}/_deploy/web (fallback)"
          fi
        '''
      }
    }

    stage('프론트엔드 모바일 - 빌드') {
      when { anyOf {
        expression { return env.CHANGED_FE_MOBILE?.trim() }
        expression { return env.FORCE_ALL == 'true' }
      } }
      steps {
        dir('kdkd_FE/kdkd_mobile') {
          script { f(env.WORKSPACE) }
          sh '''
            set -e
            echo "[mobile] PWD=$(pwd)"
            find . -maxdepth 5 -type f -name pubspec.yaml -print || true

            MODULE_DIR="$( if [ -f pubspec.yaml ]; then echo .; \
                          else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"

            if [ -z "$MODULE_DIR" ]; then
              echo "[mobile][WARN] pubspec.yaml not found → skip mobile build."
              exit 0
            fi

            echo "[mobile] module dir: $MODULE_DIR"
            cd "$MODULE_DIR"

            flutter --version
            yes | sdkmanager --licenses >/dev/null || true
            flutter pub get
            flutter build apk --release
          '''
          script {
            def hasApk = sh(script: '''
                set -e
                MODDIR="$( if [ -f pubspec.yaml ]; then echo .; \
                          else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"
                [ -n "$MODDIR" ] && ls "$MODDIR/build/app/outputs/flutter-apk/"*.apk >/dev/null 2>&1 && echo yes || echo no
              ''', returnStdout: true).trim()
            if (hasApk == 'yes') {
                def apkGlob = sh(script: '''
                  set -e
                  MODDIR="$( if [ -f pubspec.yaml ]; then echo .; \
                            else find . -maxdepth 5 -type f -name pubspec.yaml -print -quit | xargs -r dirname; fi )"
                  GLOB="$MODDIR/build/app/outputs/flutter-apk/*.apk"
                  # ./ 로 시작하면 제거 (archiveArtifacts는 ./ 패턴을 못 찾는 경우가 많음)
                  echo "${GLOB#./}"
                ''', returnStdout: true).trim()
              archiveArtifacts artifacts: apkGlob, fingerprint: true
            } else {
              echo "[mobile] no apk to archive (skipped)."
            }
          }
        }
      }
    }
  } // stages

  post {
    success { echo "${env.CUR_BRANCH} 파이프라인 성공" }
    failure { echo "파이프라인 실패" }
    always  { cleanWs(deleteDirs: true) }
  }
}