CREATE TABLE `layoffs_staging` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `date` text DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging
SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
       ) AS row_num
FROM layoffs;

DELETE 
FROM layoffs_staging
WHERE row_num > 1;

UPDATE layoffs_staging
SET company = TRIM(company);

UPDATE layoffs_staging
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

UPDATE layoffs_staging
SET country = 'United States'
WHERE country LIKE 'United States%';

UPDATE layoffs_staging
SET `date` = STR_TO_DATE(`date`, '%d-%m-%Y')
WHERE `date` IS NOT NULL AND `date` != '';

ALTER TABLE layoffs_staging
MODIFY COLUMN `date` DATE;

UPDATE layoffs_staging
SET industry = NULL
WHERE TRIM(industry) = '';

UPDATE layoffs_staging t1
JOIN layoffs_staging t2 
    ON t1.company = t2.company 
   AND t1.location = t2.location
SET t1.industry = t2.industry
WHERE t1.industry IS NULL 
  AND t2.industry IS NOT NULL;

DELETE 
FROM layoffs_staging
WHERE total_laid_off IS NULL 
  AND percentage_laid_off IS NULL;

ALTER TABLE layoffs_staging
DROP COLUMN row_num;
