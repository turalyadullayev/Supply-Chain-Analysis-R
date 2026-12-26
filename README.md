# 📊 Supply Chain & Logistics Analytics: Profitability and Risk Optimization

![R](https://img.shields.io/badge/R_Programming-%23276DC3.svg?style=for-the-badge&logo=r&logoColor=white)
![Data Analysis](https://img.shields.io/badge/Data_Analysis-Advanced-success?style=for-the-badge)
![Supply Chain](https://img.shields.io/badge/Supply_Chain-Optimization-orange?style=for-the-badge)

## 📌 Executive Summary
This repository contains a comprehensive data-driven analysis of a supply chain network. The primary objective is to transition from operational reporting to strategic decision-making by optimizing product profitability, mitigating supplier risks, and enhancing logistics efficiency.

## 🎯 Business Objectives
* **Cost Optimization:** Identify and reduce manufacturing and transportation costs.
* **Risk Mitigation:** Analyze supplier defect rates to enforce stringent quality control.
* **Logistics Efficiency:** Evaluate the relationship between lead times and sales volume and compare shipping modes.

## 🛠️ Methodology & Tech Stack
* **Data Manipulation:** Base R for data validation, grouping, aggregation, and Pearson correlation.
* **Data Visualization:** `ggplot2` for creating intuitive, business-ready visual insights.
* **Reporting:** Actionable PowerPoint presentation designed for executive review.

## 📈 Key Strategic Insights

### 1. Price and Manufacturing Cost
* **Cosmetics:** Highest mean price minus manufacturing cost (+14.31).
* **Haircare:** Mean price minus manufacturing cost is negative (−2.44).
* **Skincare:** Highest sales volume (20,731 units), with a negative mean price–manufacturing cost difference (−1.73).

These are unweighted averages across SKUs, calculated as price minus manufacturing cost. They do not include all costs and therefore do not represent net profit or realized losses. The dataset does not specify the currency.

### 2. Supplier Quality Audit
* **Supplier 5:** Highest average defect rate (2.67%) in the dataset; review quality performance against the dataset average (2.28%).
* **Supplier 1:** Lowest average defect rate (1.80%) in the dataset.

### 3. Transportation & Lead Time Dynamics
* Across 100 SKU records, Pearson correlation between `Lead times` and `Number of products sold` is **r = −0.0464**, indicating very little linear association (mean lead time: 15.96 days). This does not establish a causal effect on sales.
* Compared mean shipping costs and mean revenue across air, rail, road, and sea. Sea had the lowest mean shipping cost (4.97); route, timing and service requirements must also be considered.

Reproduce the correlation in R:

```r
df <- read.csv("supply_chain_data.csv", check.names = FALSE)
cor(df$`Lead times`, df$`Number of products sold`, method = "pearson")
# -0.04641872
```

## ▶️ Reproduce the analysis

From the repository root, run `Rscript "script (df).R"` after installing `ggplot2` (one-time: `install.packages("ggplot2")`). The script reads the included CSV, prints the summary statistics and exports five PNG charts. Set `SUPPLY_CHAIN_STATS_ONLY=1` to run only the calculations without generating plots.

## 📂 Repository Structure
| File/Folder | Description |
| :--- | :--- |
| `script (df).R` | Core R script containing data cleaning, transformation, and EDA. |
| `script result (df).txt` | Verified statistical summaries and reproducibility notes. |
| `Rplot*.png` | Exported data visualizations (`ggplot2`). |
| `supply_chain_presentation.pptx` | Final business presentation with strategic action plans. |

---
---

# 🇦🇿 📊 Təchizat Zənciri və Loqistika Analitikası: Mənfəət və Risk Optimizasiyası

## 📌 İcraçı Xülasə
Bu repozitoriya təchizat zənciri şəbəkəsinin məlumatlara əsaslanan hərtərəfli analizini ehtiva edir. Əsas məqsəd məhsul gəlirliliyini optimallaşdırmaq, təchizatçı risklərini azaltmaq və loqistika səmərəliliyini artırmaqla əməliyyat hesabatlılığından strateji qərarvermə prosesinə keçiddir.

## 🎯 Biznes Hədəfləri
* **Xərclərin Optimizasiyası:** İstehsal və daşınma xərclərinin müəyyənləşdirilməsi və azaldılması.
* **Risklərin Azaldılması:** Ciddi keyfiyyət nəzarətini təmin etmək üçün təchizatçıların defekt (qüsur) dərəcələrinin analizi.
* **Loqistika Səmərəliliyi:** Çatdırılma müddəti ilə satış həcmi arasındakı əlaqənin və nəqliyyat növləri üzrə orta daşınma xərclərinin qiymətləndirilməsi.

## 🛠️ Metodologiya və Texnologiyalar
* **Məlumat Manipulyasiyası:** Məlumatların yoxlanması, qruplaşdırılması, aqreqasiyası və Pearson korrelyasiyası üçün R-in standart funksiyaları.
* **Məlumatların Vizuallaşdırılması:** Biznes üçün aydın vizual nəticələr yaratmaq məqsədilə `ggplot2`.
* **Hesabat:** İdarə heyətinin baxışı üçün nəzərdə tutulmuş hərəkətə keçirilə bilən PowerPoint təqdimatı.

## 📈 Əsas Strateji Nəticələr

### 1. Qiymət və İstehsal Xərci
* **Kosmetika:** Qiymətlə istehsal xərci arasındakı ən yüksək orta fərq (+14,31).
* **Haircare (Saça qulluq):** Qiymətlə istehsal xərci arasında mənfi orta fərq (−2,44).
* **Skincare (Dəriyə qulluq):** Ən yüksək satış həcmi (20 731 ədəd), qiymətlə istehsal xərci arasında mənfi orta fərq (−1,73).

Bu göstəricilər SKU-lar üzrə qiymətdən istehsal xərci çıxılmaqla hesablanan çəkisiz ortalamalardır. Bütün xərcləri əhatə etmədiyi üçün xalis mənfəət və ya faktiki zərəri göstərmir. Datasetdə valyuta qeyd olunmayıb.

### 2. Təchizatçı Keyfiyyət Auditi
* **Supplier 5:** Dataset üzrə ən yüksək orta qüsur faizi (2,67%); ümumi orta göstərici (2,28%) ilə müqayisədə keyfiyyətə yenidən baxılması tövsiyə olunur.
* **Supplier 1:** Dataset üzrə ən aşağı orta qüsur faizi (1,80%).

### 3. Daşınma və Çatdırılma Müddəti Dinamikası
* 100 SKU qeydi üzrə `Lead times` və `Number of products sold` dəyişənləri arasında Pearson korrelyasiyası **r = −0,0464** olub. Bu, çox zəif xətti əlaqə deməkdir (orta müddət: 15,96 gün). Satışa səbəb-nəticə təsiri bu analizlə müəyyən olunmur.
* Hava, dəmir yolu, quru və dəniz nəqliyyatı üzrə orta daşınma xərci və gəlir müqayisə edilib. Dəniz nəqliyyatında orta daşınma xərci ən aşağıdır (4,97); seçim zamanı marşrut, müddət və xidmət şərtləri də nəzərə alınmalıdır.

## ▶️ Analizi təkrarlamaq

`ggplot2` paketini quraşdırdıqdan sonra repo qovluğunda `Rscript "script (df).R"` əmrini icra edin. Skript CSV faylını oxuyur, statistik nəticələri göstərir və beş PNG qrafik yaradır. Yalnız hesablamaları icra etmək üçün `SUPPLY_CHAIN_STATS_ONLY=1` təyin edin.

## 📂 Qovluq Strukturu
| Fayl/Qovluq | Təsvir |
| :--- | :--- |
| `script (df).R` | Məlumatların təmizlənməsi, transformasiyası və analizi üçün əsas R skripti. |
| `script result (df).txt` | Yoxlanılmış statistik xülasələr və təkrar hesablama qeydləri. |
| `Rplot*.png` | Məlumat vizuallaşdırmaları (`ggplot2`). |
| `supply_chain_presentation.pptx` | Strateji hərəkət planlarını ehtiva edən yekun biznes təqdimatı. |