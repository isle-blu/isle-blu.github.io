# 프로젝트: isle-blu.github.io (디지털 가든 겸 포트폴리오)

## 구조
이 저장소에는 글, 설정, 스타일, 직접 만든 플러그인만 있다. Quartz 코드는 빌드할 때 받는다.

- `content/`: 공개 글. 원본은 옵시디언 vault(iCloud)에 있고 `publish: true`인 글만 내보낸다. 개인 글이 섞인 원본 vault를 Quartz에 직접 연결하지 않는다.
- `quartz.config.yaml`: 사이트 설정. `@quartz-community/*` 플러그인은 Quartz에 포함된 것을 쓴다.
- `styles/custom.scss`: 모든 스타일 수정. Quartz 원본 스타일은 고치지 않는다.
- `plugins/`: 직접 만든 플러그인. `src/`를 고치면 `npm run build`로 `dist/`를 다시 만들어 함께 커밋한다.
- `.quartz-version`: 사용할 Quartz의 커밋과 버전
- `scripts/quartz.sh`: 로컬과 GitHub Actions가 함께 쓰는 빌드 명령

## 명령
- `scripts/quartz.sh build`: `public/`에 빌드
- `scripts/quartz.sh serve`: 빌드 후 미리보기. 파일을 고치면 다시 실행한다.
- Quartz 업데이트: 공식 저장소의 `docs/getting-started/upgrading.md`를 읽고 `.quartz-version`을 바꾼 뒤 빌드와 화면을 확인한다.
- "page-title, sidebar-toggle are not in quartz.lock.json" 경고는 정상이다. `plugin install --from-config`로 잠그면 이 컴퓨터의 절대 경로가 들어간다.

## 배포
- GitHub repo: isle-blu/isle-blu.github.io (공개 저장소)
- `v5`에 일반 `git push`를 하면 `.github/workflows/deploy.yml`이 배포한다.
- `npx quartz sync`와 강제 푸시는 쓰지 않는다. 원격의 다른 커밋을 지울 수 있다.

## 디자인
- 방향: tech 블로그 느낌, 다크모드 지원
- 컬러 팔레트: Midnight Navy 확정 (값은 Quartz 설정 파일에 있음)
- 코드 폰트: IBM Plex Mono 유지

## 에이전트 역할 범위
1. **오류 탐색** — 빌드 에러, 설정 오류, 플러그인 충돌 디버깅
2. **디자인** — 색상, 폰트, 레이아웃 등 theme 관련 작업

콘텐츠 구조 변경, 발행 로직 수정, 폴더 구조 재편은 별도 지시 없이 하지 않음.
작업 후 `git diff --stat`으로 변경 파일 범위 확인 습관화.
