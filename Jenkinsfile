def setupFlutterAndroid(envDir) {
  sh """
    set -e
    export FLUTTER_HOME='${envDir}/.flutter'
    export ANDROID_SDK_ROOT='${envDir}/.android-sdk'
    export PATH="\$FLUTTER_HOME/bin:\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:\$ANDROID_SDK_ROOT/platform-tools:\$PATH"

    # --- base tools (once) ---
    if ! command -v git >/dev/null 2>&1 || ! command -v curl >/dev/null 2>&1 || ! command -v unzip >/dev/null 2>&1 || ! command -v rsync >/dev/null 2>&1 || ! command -v jq >/dev/null 2>&1; then
      apt-get update -y
      DEBIAN_FRONTEND=noninteractive apt-get install -y git curl unzip rsync jq
    fi

    # --- flutter (cached) ---
    if [ ! -x "\$FLUTTER_HOME/bin/flutter" ]; then
      rm -rf "\$FLUTTER_HOME"
      git clone --depth=1 -b ${env.FLUTTER_CHANNEL} https://github.com/flutter/flutter "\$FLUTTER_HOME"
      "\$FLUTTER_HOME/bin/flutter" config --enable-web
    fi

    # --- android cmdline-tools (versioned) ---
    mkdir -p "\$ANDROID_SDK_ROOT"
    if [ ! -d "\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin" ]; then
      tmpzip=\$(mktemp /tmp/cmdtools.XXXXXX.zip)
      curl -L -o "\$tmpzip" "${env.ANDROID_CMDLINE_TOOLS_ZIP_URL}"
      mkdir -p "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
      unzip -q "\$tmpzip" -d "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
      rm -f "\$tmpzip"
      mkdir -p "\$ANDROID_SDK_ROOT/cmdline-tools/latest"
      cp -r "\$ANDROID_SDK_ROOT/cmdline-tools/_dl/cmdline-tools/"* "\$ANDROID_SDK_ROOT/cmdline-tools/latest/" || true
      rm -rf "\$ANDROID_SDK_ROOT/cmdline-tools/_dl"
    fi

    yes | sdkmanager --licenses >/dev/null 2>&1 || true
    sdkmanager --install ${env.ANDROID_SDK_PACKAGES} >/dev/null || true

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

    ANDROID_CLT_REV = "11076708"
    ANDROID_CMDLINE_TOOLS_ZIP_URL = "https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_CLT_REV}_latest.zip"
    ANDROID_SDK_PACKAGES = "\"platform-tools\" \"platforms;android-34\" \"build-tools;34.0.0\""

    FLUTTER_CHANNEL = "stable"

    GRADLE_USER_HOME = "/opt/jenkins-cache/gradle"
    PUB_CACHE        = "/opt/jenkins-cache/flutter-pub"

    BE_COMPOSE_DIR_DEFAULT = "kdkd_BE"
    BE_COMPOSE_FILE_NAME   = "docker-compose.yml"

    DOCKER_BUILDKIT = "1"
    COMPOSE_DOCKER_CLI_BUILD = "1"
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

        sh '''
          cat > /tmp/find_pubspec_dir.sh <<'EOS'
          find_pubspec_dir() {
            # 현재/하위 5단계에서 첫 pubspec.yaml의 디렉터리 반환
            if [ -f pubspec.yaml ]; then
              echo .
              return 0
            fi
            local p
            p="$(find . -maxdepth 5 -type f -name pubspec.yaml -print -quit 2>/dev/null)"
            [ -n "$p" ] && dirname "$p" || echo ""
          }
          EOS
          chmod +x /tmp/find_pubspec_dir.sh
        '''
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
            set -e
            mkdir -p "${GRADLE_USER_HOME}"
            export GRADLE_USER_HOME="${GRADLE_USER_HOME}"

            chmod +x gradlew || true
            ./gradlew --no-daemon -Dorg.gradle.jvmargs="-Xmx2g" clean bootJar -x test
          """
          archiveArtifacts artifacts: 'build/libs/*.jar', fingerprint: true
        }
      }
    }

    stage('백엔드 - docker-compose 배포') {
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
          # compose 파일 자동 탐색
          BE_COMPOSE_DIR=""
          for d in "${BE_COMPOSE_DIR_DEFAULT}" "kdkd_BE/deploy" "kdkd_BE/docker" "."; do
            if [ -f "$d/${BE_COMPOSE_FILE_NAME}" ]; then BE_COMPOSE_DIR="$d"; break; fi
          done
          if [ -z "$BE_COMPOSE_DIR" ]; then
            echo "[BE][ERROR] docker-compose.yml을 찾지 못했습니다."; exit 1
          fi
          echo "[BE] compose dir: $BE_COMPOSE_DIR"

          # docker & compose 가용성 체크
          command -v docker >/dev/null 2>&1 || { echo "[BE][ERROR] docker 미설치"; exit 1; }
          docker compose version >/dev/null 2>&1 || command -v docker-compose >/dev/null 2>&1 || { echo "[BE][ERROR] docker compose 미설치"; exit 1; }

          export DOCKER_BUILDKIT=${DOCKER_BUILDKIT}
          export COMPOSE_DOCKER_CLI_BUILD=${COMPOSE_DOCKER_CLI_BUILD}

          # .env 있으면 자동 로드
          if [ -f "$BE_COMPOSE_DIR/.env" ]; then echo "[BE] .env detected"; fi

          cd "$BE_COMPOSE_DIR"

          # 이미지 빌드 & 컨테이너 재기동
          if docker compose version >/dev/null 2>&1; then
            docker compose pull || true
            docker compose build --parallel
            docker compose up -d --remove-orphans
          else
            docker-compose pull || true
            docker-compose build
            docker-compose up -d --remove-orphans
          fi

          # 상태 확인
          (docker compose ps || docker-compose ps) || true
          echo "[BE] checking ports in use:"
          ss -lntp | awk 'NR==1 || /:8080|:80|:443/ {print}' || true

          # Health Check
          if docker compose version >/dev/null 2>&1; then
            HC=\$(docker compose ps --format json | jq -r '.[].Health' 2>/dev/null | tr -d '\\n')
          else
            HC=\$(docker-compose ps --services | xargs -I{} docker inspect --format='{{json .State.Health}}' {} 2>/dev/null | tr -d '\\n')
          fi
          echo "[BE] health: \${HC:-n/a}"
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
          script { setupFlutterAndroid(env.WORKSPACE) }
          sh '''
            set -e
            . /tmp/find_pubspec_dir.sh
            export PUB_CACHE="'${PUB_CACHE}'"
            mkdir -p "'${PUB_CACHE}'"

            echo "[web] PWD=$(pwd)"
            MODDIR="$(find_pubspec_dir)"
            if [ -z "$MODDIR" ]; then
              echo "[web][WARN] pubspec.yaml not found → skip web build."
              exit 0
            fi
            echo "[web] module dir: $MODDIR"
            cd "$MODDIR"

            flutter --version
            flutter pub get
            flutter build web --release

            [ -d build/web ] && echo "[web] build/web OK" || { echo "[web][ERROR] build output missing"; exit 1; }
          '''
          script {
            def outDir = sh(script: '''
              set -e
              . /tmp/find_pubspec_dir.sh
              MODDIR="$(find_pubspec_dir)"
              if [ -n "$MODDIR" ] && [ -d "$MODDIR/build/web" ]; then
                echo "$MODDIR/build/web"
              else
                echo ""
              fi
            ''', returnStdout: true).trim()
            env.WEB_OUTDIR = outDir ?: ''
            if (env.WEB_OUTDIR) {
              archiveArtifacts artifacts: "${env.WEB_OUTDIR}/**", fingerprint: true
            } else {
              echo "[web] no build output to archive (skipped)."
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

          if command -v sudo >/dev/null 2>&1 && [ -d /var/www ]; then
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
          script { setupFlutterAndroid(env.WORKSPACE) }
          sh '''
            set -e
            . /tmp/find_pubspec_dir.sh
            export PUB_CACHE="'${PUB_CACHE}'"
            mkdir -p "'${PUB_CACHE}'"

            echo "[mobile] PWD=$(pwd)"
            MODDIR="$(find_pubspec_dir)"
            if [ -z "$MODDIR" ]; then
              echo "[mobile][WARN] pubspec.yaml not found → skip mobile build."
              exit 0
            fi

            echo "[mobile] module dir: $MODDIR"
            cd "$MODDIR"

            flutter --version
            yes | sdkmanager --licenses >/dev/null || true
            flutter pub get
            flutter build apk --release
          '''
          script {
            def apkGlob = sh(script: '''
              set -e
              . /tmp/find_pubspec_dir.sh
              MODDIR="$(find_pubspec_dir)"
              if [ -n "$MODDIR" ] && ls "$MODDIR/build/app/outputs/flutter-apk/"*.apk >/dev/null 2>&1; then
                G="$MODDIR/build/app/outputs/flutter-apk/*.apk"
                echo "${G#./}"
              else
                echo ""
              fi
            ''', returnStdout: true).trim()
            if (apkGlob) {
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
    always  {
      cleanWs(deleteDirs: true)
    }
  }
}