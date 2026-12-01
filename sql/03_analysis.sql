-- ============================================================
-- 씨네21 영화 DB
-- 공개판의 조회 조건은 가상 데이터 예제와 맞췄습니다.
-- ============================================================

-- ============================================================
-- 뷰
-- ============================================================

-- 영화 + 장르명
CREATE OR REPLACE VIEW VW_MOVIE_GENRE AS
SELECT m.movie_id, m.movie_title, m.total_audience,
       g.genre_id, g.genre_name
  FROM MOVIE m
  JOIN MOVIE_GENRE mg ON mg.movie_id = m.movie_id
  JOIN GENRE       g  ON g.genre_id  = mg.genre_id;

-- 영화 + 국가명
CREATE OR REPLACE VIEW VW_MOVIE_COUNTRY AS
SELECT m.movie_id, m.movie_title, m.total_audience,
       c.country_id, c.country_name
  FROM MOVIE m
  JOIN MOVIE_COUNTRY mc ON mc.movie_id   = m.movie_id
  JOIN COUNTRY       c  ON c.country_id  = mc.country_id;

-- 영화 + 배우명
CREATE OR REPLACE VIEW VW_MOVIE_ACTOR AS
SELECT m.movie_id, m.movie_title, m.total_audience,
       a.actor_id, a.actor_name
  FROM MOVIE m
  JOIN MOVIE_ACTOR ma ON ma.movie_id = m.movie_id
  JOIN ACTOR       a  ON a.actor_id  = ma.actor_id;

-------------------------------------------------------------
-- 영화별 전문가 별점 통계
-------------------------------------------------------------
CREATE OR REPLACE VIEW VW_EXPERT_STAT AS
SELECT movie_id,
       COUNT(*)                                        AS review_cnt,
       ROUND(AVG(expert_rating), 2)                    AS avg_rating,
       MAX(expert_rating)                              AS max_rating,
       MIN(expert_rating)                              AS min_rating,
       CASE WHEN COUNT(*) >= 3
            THEN ROUND( (SUM(expert_rating) - MAX(expert_rating) - MIN(expert_rating))
                        / (COUNT(*) - 2), 2)
       END                                             AS trimmed_avg
  FROM EXPERT_REVIEW
 GROUP BY movie_id;

COMMIT;

-- ------------------------------------------------------------
-- 1. '예시 배우'가 나온 영화 중 누적 관객 수가 가장 많은 영화는?
-- ------------------------------------------------------------
SELECT 영화, 누적관객수
FROM (
    SELECT movie_title AS 영화,
           total_audience AS 누적관객수
    FROM VW_MOVIE_ACTOR
    WHERE actor_name = '예시 배우'
    ORDER BY total_audience DESC
)
WHERE ROWNUM = 1;


-- ------------------------------------------------------------
-- 2. 누적 관객 수가 1,000명 미만 중 가장 평점이 좋은 영화는?
-- ------------------------------------------------------------
SELECT 영화, 누적관객수, 전문가별점평균, 참여전문가수
FROM (SELECT m.movie_title AS 영화, m.total_audience AS 누적관객수,
       s.avg_rating AS 전문가별점평균, s.review_cnt AS 참여전문가수
  FROM MOVIE m
  JOIN VW_EXPERT_STAT s ON s.movie_id = m.movie_id
 WHERE m.total_audience < 1000
 ORDER BY s.avg_rating DESC)
WHERE rownum = 1;


-- ------------------------------------------------------------
-- 3. 한국 영화 중 가장 평점이 높은 영화는?
-- ------------------------------------------------------------
SELECT 영화, 전문가별점평균, 누적관객수
FROM (SELECT c.movie_title AS 영화, s.avg_rating AS 전문가별점평균, c.total_audience AS 누적관객수
  FROM VW_MOVIE_COUNTRY c
  JOIN VW_EXPERT_STAT   s ON s.movie_id = c.movie_id
 WHERE c.country_name = '한국'
 ORDER BY s.avg_rating DESC)
WHERE rownum = 1;


-- ------------------------------------------------------------
-- 4. 1~50위 영화에 가장 많은 출연을 한 배우는?
-- ------------------------------------------------------------
SELECT a.actor_name AS 배우, COUNT(*) AS 출연편수,
       LISTAGG(a.movie_title, ', ') WITHIN GROUP (ORDER BY a.movie_title) AS 출연작
  FROM VW_MOVIE_ACTOR a
 GROUP BY a.actor_name
HAVING COUNT(*) >= 2
 ORDER BY 출연편수 DESC, 배우;


-- ------------------------------------------------------------
-- 5. 각 장르별 가장 관객 수가 많은 영화를 각각 가져오시오.
-- ------------------------------------------------------------
SELECT genre_name AS 장르, movie_title AS 영화, total_audience AS 누적관객수
  FROM ( SELECT g.genre_id, g.genre_name, g.movie_title, g.total_audience,
                RANK() OVER (PARTITION BY g.genre_id ORDER BY g.total_audience DESC) AS rn
           FROM VW_MOVIE_GENRE g )
 WHERE rn = 1
 ORDER BY 누적관객수 DESC;


-- ------------------------------------------------------------
-- 6. 씨네21 전문가 별점보다 관객 별점이 더 높은 영화가 몇 편이고,
--    반대인 영화가 몇 편인지?
-- ------------------------------------------------------------
WITH cmp AS (
    SELECT m.movie_id, m.movie_title,
           (SELECT ROUND(AVG(e.expert_rating), 2)
              FROM EXPERT_REVIEW e   WHERE e.movie_id = m.movie_id) AS expert_avg,
           (SELECT ROUND(AVG(a.audience_rating), 2)
              FROM AUDIENCE_REVIEW a WHERE a.movie_id = m.movie_id) AS audience_avg
      FROM MOVIE m
)
SELECT CASE WHEN audience_avg > expert_avg THEN '관객 별점이 더 높음'
            WHEN audience_avg < expert_avg THEN '전문가 별점이 더 높음'
            ELSE '동일' END AS 구분,
       COUNT(*) AS 편수
  FROM cmp
 WHERE expert_avg IS NOT NULL
   AND audience_avg IS NOT NULL
 GROUP BY CASE WHEN audience_avg > expert_avg THEN '관객 별점이 더 높음'
               WHEN audience_avg < expert_avg THEN '전문가 별점이 더 높음'
               ELSE '동일' END
 ORDER BY 편수 DESC;


-- ------------------------------------------------------------
-- 7. 씨네21 전문가 별점에서 최고점/최저점을 제외한
--    평균 별점이 가장 높은 5개 영화
-- ------------------------------------------------------------
SELECT movie_title AS 영화, review_cnt AS 참여전문가수,
       max_rating AS 최고점, min_rating AS 최저점,
       avg_rating AS 단순평균, trimmed_avg AS 절사평균
  FROM ( SELECT m.movie_title, s.review_cnt, s.max_rating, s.min_rating,
                s.avg_rating, s.trimmed_avg,
                RANK() OVER (ORDER BY s.trimmed_avg DESC) AS rn
           FROM VW_EXPERT_STAT s
           JOIN MOVIE m ON m.movie_id = s.movie_id
          WHERE s.trimmed_avg IS NOT NULL )
 WHERE rn <= 5
 ORDER BY 절사평균 DESC;


-- ------------------------------------------------------------
-- 8. 재개봉한 영화의 제목, 재개봉 횟수, 날짜
-- ------------------------------------------------------------
SELECT m.movie_title AS 영화,
       CASE WHEN m.release_date IS NULL THEN '0000-00-00'
            ELSE TO_CHAR(m.release_date, 'YYYY-MM-DD') END AS 최초개봉일,
       COUNT(*) AS 재개봉횟수,
       LISTAGG(TO_CHAR(r.release_date, 'YYYY-MM-DD'), ' / ')
           WITHIN GROUP (ORDER BY r.release_date) AS 재개봉일
  FROM MOVIE_RE_RELEASE r
  JOIN MOVIE m ON m.movie_id = r.movie_id
 GROUP BY m.movie_title, m.release_date
 ORDER BY 재개봉횟수 DESC, 영화;


-- ------------------------------------------------------------
-- 9. 복합 장르(장르가 2개 이상)인 영화
-- ------------------------------------------------------------
SELECT movie_title AS 영화, COUNT(*) AS 장르수,
       LISTAGG(genre_name, ', ') WITHIN GROUP (ORDER BY genre_name) AS 장르
  FROM VW_MOVIE_GENRE
 GROUP BY movie_title
HAVING COUNT(*) >= 2
 ORDER BY 장르수 DESC, 영화;


-- ------------------------------------------------------------
-- 10. 국가별 누적 관객 수의 합이 가장 많은 국가
-- ------------------------------------------------------------
SELECT 국가, 영화수, 누적관객수합
FROM (SELECT country_name AS 국가, COUNT(*) AS 영화수,
       SUM(total_audience) AS 누적관객수합
  FROM VW_MOVIE_COUNTRY
 GROUP BY country_name
 ORDER BY 누적관객수합 DESC)
WHERE rownum = 1;


-- ------------------------------------------------------------
-- 11. 장르별 순위가 가장 높은 영화 3개씩
-- ------------------------------------------------------------
SELECT 장르,
       LISTAGG(영화 || ' (' || 랭킹 || '위)', '  >  ')
           WITHIN GROUP (ORDER BY 장르내순위) AS 상위3편
  FROM ( SELECT g.genre_name AS 장르, g.movie_title AS 영화, r.rank AS 랭킹,
                RANK() OVER (PARTITION BY g.genre_id ORDER BY r.rank) AS 장르내순위
           FROM VW_MOVIE_GENRE g
           JOIN MOVIE_RANK    r ON r.movie_id = g.movie_id )
 WHERE 장르내순위 <= 3
 GROUP BY 장르
 ORDER BY 장르;


-- ------------------------------------------------------------
-- 12. 전문가 별점에 가장 많이 참여한 전문가의 이름
-- ------------------------------------------------------------
SELECT 전문가, 참여편수, 평균부여점수
FROM (SELECT e.expert_name AS 전문가, COUNT(*) AS 참여편수,
       ROUND(AVG(er.expert_rating), 2) AS 평균부여점수
  FROM EXPERT_REVIEW er
  JOIN EXPERT e ON e.expert_id = er.expert_id
 GROUP BY e.expert_name
 ORDER BY 참여편수 DESC, 전문가)
WHERE rownum = 1;
