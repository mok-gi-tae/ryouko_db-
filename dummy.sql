USE ryoukoso_db;

-- 1. 유저 데이터 넣기
INSERT INTO `user` (email, user_id, password, phone, nickname, birthdate, gender) 
VALUES ('test@gmail.com', 'traveler_kim', '1234', '010-1234-5678', '김여행', '1995-05-01', 'MALE');

-- 2. 유저의 여행 성향 넣기 (유저 id 1번이 설문했다고 가정)
INSERT INTO `preference` (id, duration) 
VALUES (1, 3); -- 1번 유저, 3박 4일 일정 선호

-- 3. 성향 키워드 넣기 (1:N 구조 테스트 - 여러 줄 넣기)
-- 위에서 생성된 pref_id가 1번이라고 가정
INSERT INTO `pref_keyword` (pref_id, category, keyword_value) VALUES 
(1, 'COMPANION', '2명'),
(1, 'STYLE', '힐링'),
(1, 'STYLE', '쇼핑'),
(1, 'FOOD', '일식'),
(1, 'MOOD', '조용한');

-- 4. AI가 추천해준 장소 예시
INSERT INTO `recommend` (pref_id, place_name, category, reason, google_place) 
VALUES (1, '도쿄 타워', '랜드마크', '도쿄의 상징적인 야경 스팟입니다.', 'ChIJC3X9-H9LGGARv7-8Mvp0sVw');

-- 5. 확정된 여행 계획
INSERT INTO `travelplan` (pref_id, id, title, start_date, end_date) 
VALUES (1, 1, '나의 첫 도쿄 여행', '2026-06-01', '2026-06-04');

-- 6. 상세 일정 (1일차 첫 번째 장소)
INSERT INTO `plandetail` (plan_id, place_id, place_name, visit_day, visit_order, reason, google_place) 
VALUES (1, 1, '도쿄 타워', 1, 1, '첫날 야경 감상', 'ChIJC3X9-H9LGGARv7-8Mvp0sVw');