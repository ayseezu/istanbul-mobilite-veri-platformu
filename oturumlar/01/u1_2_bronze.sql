CREATE TABLE lake.bronze.toplu_ulasim
PARTITIONED BY (month(transition_date)) AS
SELECT
    * EXCLUDE (filename),
    parse_filename(filename) AS _kaynak_dosya,
    now() AS _yukleme_zamani
FROM read_csv(
    'veri/toplu_ulasim_2024_01.csv.gz',
    filename = true
);
INSERT INTO lake.bronze.toplu_ulasim
SELECT
    * EXCLUDE (filename),
    parse_filename(filename) AS _kaynak_dosya,
    now() AS _yukleme_zamani
FROM read_csv(
    'veri/toplu_ulasim_2024_02.csv.gz',
    filename = true
);