# 씨네21 영화 DB 모델링

씨네21 주간 랭킹을 바탕으로 영화, 출연진, 장르와 관객·전문가 리뷰의 관계를 설계한 쌍용교육센터 개인 DB 실습입니다. 논리·물리 ERD, Oracle 스키마, 데이터 적재와 검증 쿼리를 작성했습니다.

## 모델과 주요 쿼리

- 영화와 배우·감독·장르·제작국의 다대다 관계를 연결 테이블로 표현했습니다.
- 관객 리뷰와 전문가 리뷰를 분리하고, 영화 ID로 연결했습니다.
- `JOIN`과 `GROUP BY`로 출연작과 평점 통계를 조회했습니다. `RANK()`로 장르별 관객 수 순위를 계산해 공동 1위를 함께 반환합니다.

| 파일 | 내용 |
| --- | --- |
| [논리 ERD](docs/logical-erd.png) · [물리 ERD](docs/physical-erd.png) | eXERD로 작성한 모델 |
| [01_schema.sql](sql/01_schema.sql) | 테이블, 기본키·외래키·고유 제약, 시퀀스 |
| [02_demo_data.sql](sql/02_demo_data.sql) | 가상 영화, 출연진, 순위, 평점 예제 |
| [03_analysis.sql](sql/03_analysis.sql) | 조회용 뷰 4개와 장르·배우·평점 분석 쿼리 |

## 실행

Oracle과 SQL Developer 또는 SQL*Plus에서 빈 실습 스키마를 사용합니다. 저장소 루트에서 아래 순서로 실행합니다. SQL Developer에서는 스크립트 실행(F5)을 사용합니다.

~~~sql
@sql/01_schema.sql
@sql/02_demo_data.sql
@sql/03_analysis.sql
~~~

공개판은 가상 데이터를 사용합니다. 원본 DDL은 참조되는 부모 테이블이 먼저 생성되도록 순서를 조정했고, 분석 쿼리의 배우 검색 조건을 가상 데이터에 맞췄습니다. 원 실습에서는 2026년 8월 19일자 주간 랭킹을 참고했습니다. [씨네21](https://www.cine21.com/)
