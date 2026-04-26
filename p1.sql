USE home_work3;

SELECT
    id,
    `date`,
    YEAR(`date`)  AS year,
    MONTH(`date`) AS month,
    DAY(`date`)   AS day
FROM orders;
