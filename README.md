# AI Engineering Notes

인공지능학과 학부생의 기술 블로그입니다. Jekyll과 Chirpy로 빌드하고 GitHub Pages에 배포합니다. [블로그 열기](https://jsh27891-lgtm.github.io/)

## VS Code에서 열기

이미 복제한 저장소가 있다면 VS Code의 **파일 → 폴더 열기**에서 `_config.yml`이 있는 폴더를 선택합니다. 처음이라면 명령 팔레트의 **Git: Clone**에 이 저장소 주소를 입력합니다. 터미널에서도 같은 작업을 할 수 있습니다.

```sh
git clone https://github.com/jsh27891-lgtm/jsh27891-lgtm.github.io.git
cd jsh27891-lgtm.github.io
code .
```

Windows에서는 Docker Desktop과 VS Code의 Dev Containers 확장을 설치한 뒤 **Dev Containers: Reopen in Container**로 열 수 있습니다. WSL을 사용한다면 Ruby 3.4와 Bundler가 준비된 Ubuntu 터미널에서 저장소를 열어도 됩니다. 다음 명령은 모두 저장소 루트에서 실행합니다. [Chirpy 설치 안내](https://chirpy.cotes.page/posts/getting-started/)

```sh
bundle install
bundle exec jekyll serve --drafts
```

브라우저에서 `http://127.0.0.1:4000/`을 엽니다. 미리보기에서 Markdown을 저장하면 페이지가 다시 빌드됩니다. `_config.yml` 변경 후에는 서버를 다시 시작합니다. 공개판만 확인할 때는 `--drafts`를 뺍니다.

## 초안 쓰기

`_drafts/`에 날짜 없는 영문 파일명으로 Markdown 파일을 만듭니다. 첫 글은 [Q-learning 초안](_drafts/q-learning-action-value.md)입니다. 초안도 공개 저장소에서는 원본을 열람할 수 있으므로 비공개 메모나 인증 정보는 넣지 않습니다.

```yaml
---
title: "글 제목"
description: "이 글에서 답할 질문 한 문장"
categories: [Artificial Intelligence, Reinforcement Learning]
tags: [q-learning, python]
math: true
toc: true
---
```

본문은 `##`로 절을, `###`로 하위 절을 구분합니다. 목차는 이 제목으로 만들어집니다. 코드 블록은 여는 백틱 세 개 뒤에 `python`처럼 언어를 적고 백틱 세 개로 닫습니다. 수식이 있는 글에는 `math: true`를 넣고, 인라인 수식은 `$$Q(s,a)$$`처럼 씁니다. 블록 수식은 `$$`를 앞뒤 독립된 줄에 놓습니다. [Chirpy 글 작성 안내](https://chirpy.cotes.page/posts/write-a-new-post/)

### 카테고리 선택

`categories`는 상위, 하위 순서로 최대 두 항목을 적습니다. 아래 표기를 그대로 사용하면 같은 주제가 다른 이름으로 나뉘는 일을 줄일 수 있습니다. 한 단계만 필요한 글은 `categories: [Paper Review]`처럼 씁니다. 카테고리 페이지와 태그 페이지는 공개 글의 메타데이터로 자동 생성됩니다.

| 상위 | 하위 |
| --- | --- |
| Artificial Intelligence | Machine Learning · Deep Learning · Reinforcement Learning · LLM & AI Agents · Computer Vision |
| Mathematics | Linear Algebra · Probability & Statistics |
| Computer Science | Data Structures · Algorithms · Operating Systems |
| Software Engineering | Python · Git & GitHub |
| Paper Review | |
| Projects | |

## 검토하고 발행하기

1. 수정 전 **소스 제어 → Pull**로 최신 변경을 받습니다. 초안 미리보기에서 수식, 코드, 목차와 출처 링크를 확인합니다.
2. 검토가 끝난 파일을 `_posts/YYYY-MM-DD-slug.md`로 옮깁니다. 날짜는 한국 시간 기준의 실제 발행일을 사용합니다. 예를 들어 첫 글의 슬러그는 `q-learning-action-value`입니다.
3. 미리보기 서버를 중지하고 아래 검사를 실행합니다. 공개판의 내부 링크를 검사한 뒤 서버를 다시 열어 홈, 카테고리, 검색에서 새 글이 보이는지 확인합니다.

   ```sh
   bash tools/test.sh
   bundle exec jekyll serve
   ```

4. VS Code의 **소스 제어**에서 변경 내용을 읽고 의도한 파일만 스테이징해 커밋합니다. `main`에 푸시하거나 작업 브랜치의 PR을 `main`에 병합하면 배포가 시작됩니다. 초안을 계속 다듬을 때는 `_drafts/`에 둔 채 커밋할 수 있습니다.

## 배포 확인

저장소 **Settings → Pages → Build and deployment → Source**는 **GitHub Actions**를 사용합니다. [Pages 설정](https://github.com/jsh27891-lgtm/jsh27891-lgtm.github.io/settings/pages)

[Build and Deploy](https://github.com/jsh27891-lgtm/jsh27891-lgtm.github.io/actions/workflows/pages-deploy.yml)에서 이번 커밋의 `build`와 `deploy`가 모두 성공했는지 확인합니다. 실패하면 첫 번째 실패 단계의 로그를 열어 빌드 오류나 깨진 링크를 수정합니다. 문서만 수정해 실행이 생기지 않은 경우에는 **Run workflow → main**으로 수동 실행할 수 있습니다. 배포 결과는 작업 요약의 `github-pages` 주소에서 확인합니다.

## 페이지 관리

- [Projects](_tabs/projects.md)에 프로젝트별 문제 정의와 구현 기록을 추가합니다. 관련 글이나 공개 저장소가 준비되면 해당 제목 아래에 링크합니다.
- [About](_tabs/about.md)에서 소개와 관심 분야를 수정합니다. 메뉴 순서는 각 탭의 `order`로 관리합니다.
- 공개 글이 없는 동안에는 홈에 [소개 문구](index.html)가 보입니다. 첫 글을 발행하면 Chirpy의 글 목록과 페이지 나누기가 자동으로 적용됩니다.
- 사이트 제목·주소·시간대는 [_config.yml](_config.yml), 영문 메뉴 이름은 [_data/locales/ko-KR.yml](_data/locales/ko-KR.yml)에서 관리합니다.
