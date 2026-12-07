# 연미경 공식 홈페이지 (텍스트 기반 · SEO/AEO/GEO 대응)

`index.html` 한 파일로 된 정적 사이트입니다. 빌드 도구·외부 라이브러리·유료 서비스가 필요 없습니다.
모든 핵심 정보(주소·전화·영업시간·메뉴·가격·FAQ)는 **HTML 텍스트**로 들어 있고, 사진은 보조 수단입니다.

## 폴더 구성

```
yeonmikyung-site/
├── index.html          메인 페이지 (전체 내용 + CSS + JSON-LD 구조화 데이터)
├── favicon.svg         탭 아이콘 (김밥 한 조각)
├── robots.txt          크롤러 허용 + AI 크롤러(GPTBot·ClaudeBot·PerplexityBot 등) 허용 + sitemap 위치
├── sitemap.xml         검색엔진용 사이트맵
├── llms.txt            AI에게 매장 정보를 요약해 주는 텍스트 파일
├── .nojekyll           GitHub Pages의 Jekyll 처리를 끄는 빈 파일
├── assets/             웹용으로 줄인 사진 (총 약 900KB)
│   ├── hero-gimbap-set.jpg   대표 사진 (참치김밥·즉석떡볶이)
│   ├── egg-gimbap.jpg        계란김밥
│   ├── tuna-ramen.jpg        참치김밥 + 라면
│   ├── tteokbokki.jpg        즉석떡볶이
│   ├── menu-board.jpg        매장 메뉴판
│   └── og-image.jpg          카카오톡·SNS 공유 미리보기 (1200×630)
├── preview/            PC/모바일 화면 캡처 (확인용, .gitignore로 배포 제외)
├── README.md           이 파일
└── GEMINI-PROMPT.md    제미나이로 고칠 때 복사해 쓰는 프롬프트
```

## 배포 현황 (GitHub Pages · 0원)

- 저장소: https://github.com/xoals3652-star/yeonmikyung (Public)
- 라이브 주소: **https://xoals3652-star.github.io/yeonmikyung/**
- 발행 브랜치: **`gh-pages`** (Pages의 Deploy from a branch 소스가 이 브랜치로 잡혀 있습니다)
- 작업 브랜치: **`main`** — 내용은 gh-pages와 항상 같게 유지합니다.

### 고친 내용을 라이브에 반영하는 법

```
cd yeonmikyung-site
git add -A
git commit -m "수정 내용"
git push origin main
git push -f origin main:gh-pages     # gh-pages를 main과 똑같이 맞추면 1~2분 뒤 사이트에 반영
echo ./deploy.sh 로 한 번에 실행해도 됩니다.
```

> Pages 소스를 `main` / `/(root)`로 바꾸고 싶다면 저장소 Settings → Pages에서 Branch를 main으로 바꾸면 됩니다(선택 사항, 지금도 정상 동작).

> 주소가 바뀌면(저장소 이름 변경, 사용자 도메인 연결 등) `index.html`의 `canonical`, `og:url`, `og:image`,
> JSON-LD의 `url`·`@id`·`image`와 `robots.txt`·`sitemap.xml`의 주소를 함께 바꿔야 합니다.
> 그리고 `deploy.sh`로 main·gh-pages를 함께 다시 올립니다.

### 검색·AI에 등록 (모두 무료)

| 채널 | 할 일 | 비고 |
|---|---|---|
| Google | Search Console에 사이트 추가 → 소유 확인(HTML 파일 업로드가 가장 간단) → sitemap 제출 | 무료 |
| 네이버 | 네이버 서치어드바이저 → 사이트 등록 → 소유 확인(HTML 파일 업로드 또는 meta 태그) → 사이트맵 제출 | 무료. `robots.txt`가 이미 크롤러를 허용 |
| 카카오톡 공유 | og-image.jpg가 자동으로 미리보기로 뜸 | 별도 작업 없음 |

소유 확인용 **HTML 파일이나 meta 태그를 받게 되면** 사이트 폴더에 넣고 다시 배포하면 됩니다.

## 임시휴무·명절 공지 넣는 법

`index.html`의 `<body>` 바로 아래에 `[임시휴무 공지 자리]` 주석 블록이 있습니다. 주석 기호 `<!--` 와 `-->` 를 지우고
날짜·사유를 고치면 화면 맨 위에 빨간 안내 띠가 나옵니다. 정상 영업으로 돌아오면 다시 주석으로 감싸 두세요.
네이버 플레이스 ‘새소식’·카카오맵·당근의 임시휴무 반영과 같은 내용으로 맞추면 됩니다.

## 고친 뒤 확인하는 법

- 브라우저에서 `index.html`을 열어 PC 폭과 모바일 폭(개발자도구 → 기기 모드 390px)에서 확인.
- 구조화 데이터 검증: Google **Rich Results Test**(search.google.com/test/rich-results)에 배포 주소를 넣으면
  `Restaurant`·`FAQPage`가 인식되는지 보여 줍니다.
- 가격을 고칠 때는 **세 곳**을 함께: ① 화면 표 ② JSON-LD `hasMenu` ③ FAQ 답변 문장.

## 정보 기준일

2026년 12월 7일. 메뉴·가격은 2026년 11월 28일 확정본, 영업시간은 2026년 12월 기준(월~토 10:00~20:00, 일요일 정기휴무)입니다.
