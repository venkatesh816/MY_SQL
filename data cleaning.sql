select * 
from layoffs;

-- 1. Remove Duplicates
-- 2. Standardize the data
-- 3. Null values  or blank values
-- 4. Remove any columns

with duplicate_cte as(
select * ,
row_number() over( partition by
company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num 
from layoffs_staging
)
select *  
from duplicate_cte 
where row_num > 1;


CREATE TABLE `layoffs_staging2` (
    `company` text,
    `location` text,
    `industry` text,
    `total_laid_off` int DEFAULT NULL,
    `percentage_laid_off` text,
    `date` text,
    `stage` text,
    `country` text,
    `funds_raised_millions` int DEFAULT NULL,
    `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from layoffs_staging2;

insert into layoffs_staging2
select * ,
row_number() over( partition by
company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions) as row_num 
from layoffs_staging;

select * from layoffs_staging2;

select *  
from layoffs_staging2 
where row_num > 1;

delete from
layoffs_staging2
where row_num > 1;

select * from layoffs_staging2;

-- standardizing data

select company, trim(company)
from layoffs_staging;

update layoffs_staging
set company = trim(company);

select company, trim(company)
from layoffs_staging;

select * 
from layoffs_staging
where industry like 'crypto%';

SELECT @@SQL_SAFE_UPDATES;

SET SQL_SAFE_UPDATES = 0;

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

UPDATE layoffs_staging2
SET Country = 'United States'
WHERE Country LIKE 'United%';

select distinct country, trim(Trailing '.' from country)
from layoffs_staging2
order by 1;

select * from layoffs_staging2;

select `date`,
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date`,'%m/%d/%Y');

Alter table layoffs_staging2
modify column `date` date;

select * 
from layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null;

update layoffs_staging2
set industry= null
where industry ='';

select * from layoffs_staging2
where company = 'Airbnb';

select  t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
 on t1.company = t2.company
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

update layoffs_staging2 t1 
join layoffs_staging2 t2
on t1.company = t2.company 
set t1.industry = t2.industry
where t1.industry is null 
and t2.industry is not null;

select * 
from layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null;

delete from layoffs_staging2
where total_laid_off is null 
and percentage_laid_off is null;

select * 
from layoffs_staging2;

alter table layoffs_staging2
drop column row_num;