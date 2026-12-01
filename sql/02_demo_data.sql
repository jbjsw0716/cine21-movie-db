-- 가상 영화와 리뷰로 조회 예제를 재현합니다.
INSERT INTO age_rating (age_rating_id, age_rating_name) VALUES (900001, '전체 관람가');
INSERT INTO genre (genre_id, genre_name) VALUES (900001, '드라마');
INSERT INTO genre (genre_id, genre_name) VALUES (900002, '모험');
INSERT INTO country (country_id, country_name) VALUES (900001, '한국');
INSERT INTO actor (actor_id, actor_name) VALUES (900001, '예시 배우');
INSERT INTO director (director_id, director_name) VALUES (900001, '예시 감독');

INSERT INTO movie (movie_id, movie_title, release_date, age_rating_id, running_time, total_audience)
VALUES (900001, '가상의 여름', DATE '2026-07-01', 900001, 102, 700);
INSERT INTO movie (movie_id, movie_title, release_date, age_rating_id, running_time, total_audience)
VALUES (900002, '가상의 지도', DATE '2026-07-08', 900001, 116, 700);

INSERT INTO movie_genre (movie_genre_id, movie_id, genre_id) VALUES (900001, 900001, 900001);
INSERT INTO movie_genre (movie_genre_id, movie_id, genre_id) VALUES (900002, 900002, 900001);
INSERT INTO movie_genre (movie_genre_id, movie_id, genre_id) VALUES (900003, 900002, 900002);
INSERT INTO movie_country (movie_country_id, movie_id, country_id) VALUES (900001, 900001, 900001);
INSERT INTO movie_country (movie_country_id, movie_id, country_id) VALUES (900002, 900002, 900001);
INSERT INTO movie_actor (movie_actor_id, movie_id, actor_id) VALUES (900001, 900001, 900001);
INSERT INTO movie_actor (movie_actor_id, movie_id, actor_id) VALUES (900002, 900002, 900001);
INSERT INTO movie_director (movie_director_id, movie_id, director_id) VALUES (900001, 900001, 900001);
INSERT INTO movie_rank (rank_id, movie_id, rank) VALUES (900001, 900001, 1);
INSERT INTO movie_rank (rank_id, movie_id, rank) VALUES (900002, 900002, 2);
INSERT INTO movie_re_release (re_release_id, movie_id, release_date) VALUES (900001, 900001, DATE '2026-08-01');

INSERT INTO audience (audience_id, audience_login_id) VALUES (900001, 'demo-audience');
INSERT INTO audience_review (review_id, movie_id, audience_id, audience_rating, review_content, created_at)
VALUES (900001, 900001, 900001, 9, '가상 관객 리뷰', DATE '2026-07-02');

INSERT INTO expert (expert_id, expert_name) VALUES (900001, '예시 평론가 A');
INSERT INTO expert (expert_id, expert_name) VALUES (900002, '예시 평론가 B');
INSERT INTO expert (expert_id, expert_name) VALUES (900003, '예시 평론가 C');
INSERT INTO expert_review (review_id, movie_id, expert_id, expert_rating) VALUES (900001, 900001, 900001, 7);
INSERT INTO expert_review (review_id, movie_id, expert_id, expert_rating) VALUES (900002, 900001, 900002, 8);
INSERT INTO expert_review (review_id, movie_id, expert_id, expert_rating) VALUES (900003, 900001, 900003, 9);
COMMIT;
