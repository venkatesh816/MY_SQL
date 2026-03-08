use world_layoffs;
show Tables;

select * from layoffs;

-- 1. Remove Duplicates
-- 2. Standardize the data
-- 3. Null values  or blank values
-- 4. Remove any columns

create table layoffs_staging
like layoffs;

select * from layoffs_staging;

insert layoffs_staging
select * 
from layoffs;