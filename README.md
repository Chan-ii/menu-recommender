# 오늘 뭐 먹지? (What to Eat)

시간·동행·날씨·계절·기분·예산·맵기 7가지 질문에 답하면 메뉴를 추천해 주는 정적 웹앱.

- 순수 HTML/CSS/JS (빌드 없음), 추천 로직은 `index.html` 안의 점수 계산
- "이거 먹을래요"를 누르면 Supabase `menu_picks`에 익명 기록 → "오늘 인기 메뉴 TOP 5"
- 마이그레이션: `supabase/migrations`
