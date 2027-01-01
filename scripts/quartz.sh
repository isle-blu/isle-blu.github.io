#!/usr/bin/env bash
# 고정한 버전의 Quartz를 받아 이 저장소의 글, 설정, 스타일, 플러그인으로 사이트를 만든다.
#   scripts/quartz.sh build            public/에 빌드
#   scripts/quartz.sh serve [포트]     빌드한 뒤 http://localhost:8080 미리보기 (글을 고치면 다시 실행)
#   scripts/quartz.sh plugin <인자>    플러그인 명령 (예: plugin install --latest)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
read -r commit version < "$root/.quartz-version"
quartz="$root/.quartz-build/$commit"

if [ ! -f "$quartz/.ready" ]; then
  echo "Quartz $version 받는 중"
  rm -rf "$quartz"
  git init -q "$quartz"
  git -C "$quartz" fetch -q --depth 1 https://github.com/jackyzha0/quartz.git "$commit"
  git -C "$quartz" -c advice.detachedHead=false checkout -q FETCH_HEAD
  (cd "$quartz" && npm ci --no-audit --no-fund)
  touch "$quartz/.ready"
fi

# 설정의 ./plugins/<이름>은 Quartz 폴더를 기준으로 풀리므로 매번 새로 복사한다
rm -rf "$quartz/plugins"
cp -R "$root/plugins" "$quartz/plugins"
cp "$root/styles/custom.scss" "$quartz/quartz/styles/custom.scss"
if [ -d "$root/static" ]; then cp -R "$root/static/." "$quartz/quartz/static/"; fi

cd "$quartz"
config="$root/quartz.config.yaml"

# 개인 컴퓨터의 경로가 잠금 파일에 들어가면 CI에서 플러그인을 찾지 못한다
check_lock() {
  if grep -nE '"resolved": "/' "$root/quartz.lock.json"; then
    echo "오류: quartz.lock.json에 절대 경로가 있습니다. 위 항목을 지우세요." >&2
    exit 1
  fi
}

command="${1:-build}"
if [ $# -gt 0 ]; then shift; fi
case "$command" in
  build | serve)
    check_lock
    npx quartz plugin install --config "$config"
    args=(--config "$config" --directory "$root/content" --output "$root/public")
    # 로컬에서도 CI처럼 플러그인을 하나라도 못 불러오면 멈춘다
    CI=true npx quartz build "${args[@]}"
    if [ "$command" = serve ]; then
      exec node "$root/scripts/preview.mjs" "$quartz" "$root/public" "${1:-8080}"
    fi
    ;;
  plugin)
    npx quartz plugin "$@" --config "$config"
    check_lock
    ;;
  *)
    echo "알 수 없는 명령: $command (build, serve, plugin 중 하나)" >&2
    exit 1
    ;;
esac
