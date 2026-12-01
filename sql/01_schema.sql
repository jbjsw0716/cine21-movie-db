SET SQLBLANKLINES ON

-- 부모 테이블인 관람 등급과 영화를 먼저 생성합니다.

/* ============================================================
   AGE_RATING > 관람 등급 테이블
   ============================================================ */

CREATE TABLE AGE_RATING (
    age_rating_id    NUMBER          CONSTRAINT pk_age_rating PRIMARY KEY,
    age_rating_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE age_rating_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE > 영화 테이블
   ============================================================ */

CREATE TABLE MOVIE (
    movie_id         NUMBER          CONSTRAINT pk_movie PRIMARY KEY,
    movie_title      VARCHAR2(200)   NOT NULL,
    release_date     DATE,
    age_rating_id    NUMBER,
    running_time     NUMBER,
    total_audience   NUMBER,
    synopsis         CLOB,

    CONSTRAINT fk_movie_age_rating
        FOREIGN KEY (age_rating_id)
        REFERENCES AGE_RATING(age_rating_id)
);

CREATE SEQUENCE movie_id_seq
    START WITH 1001
    INCREMENT BY 1;

/* ============================================================
   GENRE > 장르 테이블
   ============================================================ */

CREATE TABLE GENRE (
    genre_id    NUMBER          CONSTRAINT pk_genre PRIMARY KEY,
    genre_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE genre_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE_GENRE > 영화 장르 테이블
   ============================================================ */

CREATE TABLE MOVIE_GENRE (
    movie_genre_id  NUMBER   CONSTRAINT pk_movie_genre PRIMARY KEY,
    movie_id        NUMBER   NOT NULL,
    genre_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_genre_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_genre_genre
        FOREIGN KEY (genre_id)
        REFERENCES GENRE(genre_id),

    CONSTRAINT uk_movie_genre
        UNIQUE (movie_id, genre_id)
);

CREATE SEQUENCE movie_genre_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   COUNTRY > 국가 테이블
   ============================================================ */

CREATE TABLE COUNTRY (
    country_id    NUMBER          CONSTRAINT pk_country PRIMARY KEY,
    country_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE country_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE_COUNTRY > 영화 국가 테이블
   ============================================================ */

CREATE TABLE MOVIE_COUNTRY (
    movie_country_id  NUMBER   CONSTRAINT pk_movie_country PRIMARY KEY,
    movie_id          NUMBER   NOT NULL,
    country_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_country_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_country_country
        FOREIGN KEY (country_id)
        REFERENCES COUNTRY(country_id),

    CONSTRAINT uk_movie_country
        UNIQUE (movie_id, country_id)
);

CREATE SEQUENCE movie_country_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   DIRECTOR > 감독 테이블
   ============================================================ */

CREATE TABLE DIRECTOR (
    director_id    NUMBER          CONSTRAINT pk_director PRIMARY KEY,
    director_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE director_id_seq
    START WITH 101
    INCREMENT BY 1;

/* ============================================================
   MOVIE_DIRECTOR > 영화 감독 테이블
   ============================================================ */

CREATE TABLE MOVIE_DIRECTOR (
    movie_director_id  NUMBER   CONSTRAINT pk_movie_director PRIMARY KEY,
    movie_id           NUMBER   NOT NULL,
    director_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_director_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_director_director
        FOREIGN KEY (director_id)
        REFERENCES DIRECTOR(director_id),

    CONSTRAINT uk_movie_director
        UNIQUE (movie_id, director_id)
);

CREATE SEQUENCE movie_director_id_seq
	START WITH 1
	INCREMENT BY 1;

/* ============================================================
   ACTOR > 배우 테이블
   ============================================================ */

CREATE TABLE ACTOR (
    actor_id    NUMBER          CONSTRAINT pk_actor PRIMARY KEY,
    actor_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE actor_id_seq
    START WITH 101
    INCREMENT BY 1;

/* ============================================================
   MOVIE_ACTOR > 영화 배우 테이블
   ============================================================ */

CREATE TABLE MOVIE_ACTOR (
    movie_actor_id  NUMBER   CONSTRAINT pk_movie_actor PRIMARY KEY,
    movie_id        NUMBER   NOT NULL,
    actor_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_actor_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_actor_actor
        FOREIGN KEY (actor_id)
        REFERENCES ACTOR(actor_id),

    CONSTRAINT uk_movie_actor
        UNIQUE (movie_id, actor_id)
);

CREATE SEQUENCE movie_actor_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   STAFF_DEPARTMENT > 스태프 분야 테이블 (각본, 음악, 의상 등)
   ============================================================ */

CREATE TABLE STAFF_DEPARTMENT (
    department_id    NUMBER          CONSTRAINT pk_staff_department PRIMARY KEY,
    department_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE department_id_seq
    START WITH 1
    INCREMENT BY 1;


/* ============================================================
   STAFF > 스태프 테이블
   ============================================================ */

CREATE TABLE STAFF (
    staff_id       NUMBER          CONSTRAINT pk_staff PRIMARY KEY,
    department_id  NUMBER          NOT NULL,
    staff_name     VARCHAR2(100)   NOT NULL,

    CONSTRAINT fk_staff_department
        FOREIGN KEY (department_id)
        REFERENCES STAFF_DEPARTMENT(department_id)
);

CREATE SEQUENCE staff_id_seq
    START WITH 101
    INCREMENT BY 1;

/* ============================================================
   MOVIE_STAFF > 영화 스태프 테이블
   ============================================================ */

CREATE TABLE MOVIE_STAFF (
    movie_staff_id  NUMBER   CONSTRAINT pk_movie_staff PRIMARY KEY,
    movie_id        NUMBER   NOT NULL,
    staff_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_staff_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_staff_staff
        FOREIGN KEY (staff_id)
        REFERENCES STAFF(staff_id),

    CONSTRAINT uk_movie_staff
        UNIQUE (movie_id, staff_id)
);

CREATE SEQUENCE movie_staff_id_seq
	START WITH 1
	INCREMENT BY 1;

/* ============================================================
   COMPANY > 회사 테이블
   ============================================================ */

CREATE TABLE COMPANY (
    company_id    NUMBER           CONSTRAINT pk_company PRIMARY KEY,
    company_name  VARCHAR2(200)    NOT NULL
);

CREATE SEQUENCE company_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   COMPANY_TYPE > 회사 타입 테이블 (배급, 수입 등)
   ============================================================ */

CREATE TABLE COMPANY_TYPE (
    company_type_id    NUMBER          CONSTRAINT pk_company_type PRIMARY KEY,
    company_type_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE company_type_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE_COMPANY > 영화 회사 테이블
   ============================================================ */

CREATE TABLE MOVIE_COMPANY (
    movie_company_id  NUMBER   CONSTRAINT pk_movie_company PRIMARY KEY,
    movie_id          NUMBER   NOT NULL,
    company_id        NUMBER   NOT NULL,

    CONSTRAINT fk_movie_company_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_movie_company_company
        FOREIGN KEY (company_id)
        REFERENCES COMPANY(company_id),

    CONSTRAINT uk_movie_company
        UNIQUE (movie_id, company_id)
);

CREATE SEQUENCE movie_company_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   COMPANY_TYPE_MAPPING > 회사 정보 매핑 테이블 > 복합 PK > N:M 관계 > 시퀀스 불필요
   ============================================================ */

CREATE TABLE COMPANY_TYPE_MAPPING (
    company_id       NUMBER   NOT NULL,
    company_type_id  NUMBER   NOT NULL,

    CONSTRAINT pk_company_type_mapping
        PRIMARY KEY (company_id, company_type_id),

    CONSTRAINT fk_company_type_mapping_company
        FOREIGN KEY (company_id)
        REFERENCES COMPANY(company_id),

    CONSTRAINT fk_company_type_mapping_type
        FOREIGN KEY (company_type_id)
        REFERENCES COMPANY_TYPE(company_type_id)
);

/* ============================================================
   AUDIENCE > 관객 정보 테이블
   ============================================================ */

CREATE TABLE AUDIENCE (
    audience_id        NUMBER          CONSTRAINT pk_audience PRIMARY KEY,
    audience_login_id  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE audience_id_seq
    START WITH 101
    INCREMENT BY 1;

/* ============================================================
   AUDIENCE_REVIEW > 관객 리뷰 테이블
   ============================================================ */

CREATE TABLE AUDIENCE_REVIEW (
    review_id        NUMBER          CONSTRAINT pk_audience_review PRIMARY KEY,
    movie_id         NUMBER          NOT NULL,
    audience_id      NUMBER          NOT NULL,
    audience_rating  NUMBER(4,2),
    review_content   CLOB,
    created_at       DATE            NOT NULL,

    CONSTRAINT fk_audience_review_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_audience_review_audience
        FOREIGN KEY (audience_id)
        REFERENCES AUDIENCE(audience_id),

    CONSTRAINT ck_audience_rating
        CHECK (audience_rating BETWEEN 0 AND 10),

    CONSTRAINT uk_audience_review
        UNIQUE (movie_id, audience_id)
);

CREATE SEQUENCE audience_review_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   EXPERT > 전문가 정보 테이블
   ============================================================ */

CREATE TABLE EXPERT (
    expert_id    NUMBER          CONSTRAINT pk_expert PRIMARY KEY,
    expert_name  VARCHAR2(100)   NOT NULL
);

CREATE SEQUENCE expert_id_seq
    START WITH 101
    INCREMENT BY 1;

/* ============================================================
   EXPERT_REVIEW > 전문가 리뷰 테이블
   ============================================================ */

CREATE TABLE EXPERT_REVIEW (
    review_id        NUMBER          CONSTRAINT pk_expert_review PRIMARY KEY,
    movie_id         NUMBER          NOT NULL,
    expert_id        NUMBER          NOT NULL,
    expert_rating    NUMBER(4,2),
    review_content   CLOB,
    created_at       DATE,

    CONSTRAINT fk_expert_review_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id),

    CONSTRAINT fk_expert_review_expert
        FOREIGN KEY (expert_id)
        REFERENCES EXPERT(expert_id),

    CONSTRAINT ck_expert_rating
        CHECK (expert_rating BETWEEN 0 AND 10),

    CONSTRAINT uk_expert_review
        UNIQUE (movie_id, expert_id)
);

CREATE SEQUENCE expert_review_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE_RE_RELEASE > 영화 재개봉 일자 테이블
   ============================================================ */

CREATE TABLE MOVIE_RE_RELEASE (
    re_release_id  NUMBER   CONSTRAINT pk_movie_re_release PRIMARY KEY,
    movie_id       NUMBER   NOT NULL,
    release_date   DATE,

    CONSTRAINT fk_re_release_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id)
);

CREATE SEQUENCE re_release_id_seq
    START WITH 1
    INCREMENT BY 1;

/* ============================================================
   MOVIE_RANK > 영화 랭킹(1주일 기준) 테이블
   ============================================================ */

CREATE TABLE MOVIE_RANK (
    rank_id   NUMBER   CONSTRAINT pk_movie_rank PRIMARY KEY,
    movie_id  NUMBER   NOT NULL,
    rank      NUMBER   NOT NULL,

    CONSTRAINT fk_movie_rank_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIE(movie_id)
);

CREATE SEQUENCE rank_id_seq
	START WITH 1
	INCREMENT BY 1;

COMMIT;
