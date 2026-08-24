# World Layoffs Data Cleaning (SQL)

## Overview
This project focuses on cleaning and preparing the **World Layoffs** dataset using MySQL Workbench. The main goal was to transform raw, messy data into a clean, standardized format ready for Exploratory Data Analysis (EDA).

## Key Cleaning Steps
- **Duplicate Removal:** Identified and removed duplicate rows using window functions (`ROW_NUMBER()`).
- **Standardizing Data:** Cleaned whitespaces (`TRIM`), converted date formats using `STR_TO_DATE()`, and fixed character escaping (e.g., `'Bally\'s'`).
- **Null & Blank Values:** Handled blank spaces by converting them to `NULL` and used self-joins to populate missing data across matching records.
- **Column Cleanup:** Dropped unnecessary helper columns post-cleaning.

## Tools Used
- **Database:** MySQL Workbench
- **Language:** SQL
