-- Data Cleaning --

Select *
from layoffs;

-- remove duplicates
-- standardize the data
-- null values or blank values
-- remove any columns OR ROWS




CREATE TABLE LAYOFFS_STAGING
LIKE layoffs;

Select *
from LAYOFFS_STAGING;

INSERT LAYOFFS_STAGING
SELECT *
FROM layoffs;



SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) AS row_num
FROM layoffs_staging;


WITH duplicate_cte as 
(SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) AS row_num
FROM layoffs_staging
)
select *
from duplicate_cte;




SELECT *
FROM layoffs_staging
WHERE company = 'casper';



delete
from duplicate_cte
WHERE ROW_NUM >1;










CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `ROW_NUM`	 INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;




INSERT INTO Layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) AS row_num
FROM layoffs_staging;

DELETE 
FROM layoffs_staging2
WHERE ROW_NUM  >1;

SELECT * 
FROM layoffs_staging2;

-- LAST PAUSE IN THE VIDEO ON "STANDARDIZATION DATA" 17:49 TIME--

update layoffs_staging2
set company = trim(company);

select company
from layoffs_staging2;

select *
from layoffs_staging2
where industry like 'crypto%';

UPDATE  layoffs_staging2
SET  INDUSTRY = 'Crypto'
WHERE  INDUSTRY LIKE 'crypto%';


SELECT distinct INDUSTRY
FROM layoffs_staging2;

SELECT distinct COUNTRY
FROM layoffs_staging2
ORDER BY 1;

UPDATE layoffs_staging2
SET COUNTRY ='USA'
WHERE COUNTRY LIKE 'UNITED%STATES%';




ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%d-%m-%Y');

select *
from layoffs_staging2;

ALTER TABLE layoffs_staging2
DROP COLUMN ROW_NUM;





-- nulls  33:00--


SELECT industry, LENGTH(industry), HEX(industry)
FROM layoffs_staging2
WHERE industry IS NULL 
   OR industry = '' 
   OR TRIM(industry) = '';
   
   
   
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry IS NOT NULL 
  AND (TRIM(industry) = '' OR LENGTH(TRIM(industry)) = 0);
  
  select *
  from layoffs_staging2  T1
  join layoffs_staging2  T2
		on t1.company = t2.company
        and t1.location = t2.location
where t1.industry is null
and t2.industry is not null;


UPDATE layoffs_staging2  T1
 join layoffs_staging2  T2
		on t1.company = t2.company
        and t1.location = t2.location
        SET T1.INDUSTRY = T2.INDUSTRY
        WHERE T1.INDUSTRY IS NULL
        AND T2.INDUSTRY IS NOT NULL;
SELECT  *
FROM layoffs_staging2
WHERE INDUSTRY = 'Digital gaming';


SELECT *

FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL ;
