# 퍼스널컬러 진단 사이트
1. Supabase: SQL Editor에서 backend/schema.sql 실행 → Database URL 복사
2. 백엔드(Render): Root=backend, Build `pip install -r requirements.txt`, Start `uvicorn main:app --host 0.0.0.0 --port $PORT`
   환경변수: DATABASE_URL, OPENAI_API_KEY, AI_MODEL(기본 gpt-6-luna), DAILY_AI_LIMIT=300, FRONT_ORIGINS=프론트 주소
3. 프론트: index.html / dashboard.html 의 `window.API_BASE`를 Render 주소로 설정(스크립트 위에 <script>window.API_BASE="https://..."</script> 추가) 후 Vercel/GitHub Pages 배포
4. 로컬 테스트: 카메라는 https 또는 localhost에서만 동작. `python -m http.server 5500` (frontend 폴더)
