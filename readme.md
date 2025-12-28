# Sentiment-Aware Product Recommendation System

## Overview
This project implements a **sentiment-aware product recommendation system** using customer review data. The goal is to analyze **unstructured review text** together with **structured product metadata** to infer consumer preferences at the **brand** and **category** level and generate **explainable product recommendations**.

The solution is designed to demonstrate **application-level Data Science and NLU skills**, focusing on interpretability, decision-making, and end-to-end reproducibility rather than overly complex modeling.

---

## Dataset
The dataset contains approximately **71,000 customer reviews**, including:
- Review text and review titles
- Star ratings (1–5)
- Brand names
- Hierarchical product categories
- Product names and metadata

**Source:**  
https://lnkd.in/guXPbKgc

---

## Problem Understanding
Customer reviews contain signals about:
- How users feel about products
- Which brands are trusted or disliked
- Which product categories perform consistently well or poorly

The objective is to:
1. Extract meaningful sentiment from reviews  
2. Infer brand and category affinity  
3. Build a **simple, sentiment-aware recommendation system**  
4. Clearly explain all design decisions  

---

## Approach

### 1. Data Understanding & Analysis
- Loaded the full dataset and analyzed schema, missing values, and distributions
- Examined review length and rating skew
- Identified existing structured fields (brand, categories, ratings)

### 2. Sentiment Analysis
- **Ratings** were used as the primary sentiment signal (robust and reliable)
- **Text-based sentiment (VADER)** was used as a refinement to capture intensity and nuance
- A weighted sentiment score was computed by combining:
  - Normalized rating
  - Text sentiment intensity

### 3. Brand & Category Modeling
- Hierarchical product categories were processed to extract **mid-level categories**
- Noisy or non-informative category labels were filtered
- Aggregated sentiment was used to compute:
  - **Brand affinity**
  - **Category affinity**
- Minimum review thresholds were applied to ensure reliability

### 4. Recommendation System
- Products are ranked using a sentiment-aware scoring function that combines:
  - Brand-level sentiment
  - Category-level sentiment
  - Product-level sentiment
- Recommendations are **simple, explainable, and interpretable**
- Low-affinity brands and categories are penalized or excluded

---

## Project Structure
```
review_sentiment_project/
├── data/
│   ├── raw/                          # Original dataset
│   └── processed/                    # Processed dataset used for modeling
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   └── 02_recommendation_engine.ipynb
├── outputs/
│   └── top_recommendations.csv
├── requirements.txt
├── Dockerfile
└── README.md
```

---

## How to Run (Without Docker)

### 1. Install Dependencies
```bash
pip install -r requirements.txt
```

### 2. Execute Notebooks
Run notebooks in the following order:
- `01_data_understanding.ipynb`
- `02_recommendation_engine.ipynb`

Final recommendations will be saved to:
```bash
outputs/top_recommendations.csv
```

---

## How to Run (With Docker)

### 1. Build Docker Image
```bash
docker build -t sentiment-recommender .
```

### 2. Run Container
```bash
docker run -it sentiment-recommender
```

The container provides a reproducible environment for running the project.

---

## Design Decisions
- Structured columns were preferred over text extraction when available
- Sentiment modeling prioritizes robustness and interpretability
- Recommendation logic is intentionally simple and explainable
- Overengineering was avoided to maintain clarity and reliability

---

## Limitations & Future Improvements
- User-level personalization is limited due to sparse user data
- Advanced NLP models (e.g., transformer-based sentiment models) could be explored
- Recommendation score weights can be tuned or learned automatically
- Pipeline can be converted fully into scripts for automated deployment

---

## Contact

**Abdul Hadi**

📧 Email: abdulhadizeeshan79@gmail.com  
💼 LinkedIn: [linkedin.com/in/abdul-hadi-070727259](https://www.linkedin.com/in/abdul-hadi-070727259/)

---
