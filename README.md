# 📊 Supply Chain & Logistics Analytics: Profitability and Risk Optimization

![R](https://img.shields.io/badge/R_Programming-%23276DC3.svg?style=for-the-badge&logo=r&logoColor=white)
![Data Analysis](https://img.shields.io/badge/Data_Analysis-Advanced-success?style=for-the-badge)
![Supply Chain](https://img.shields.io/badge/Supply_Chain-Optimization-orange?style=for-the-badge)

## 📌 Executive Summary
This repository contains a comprehensive data-driven analysis of a supply chain network. The primary objective is to transition from operational reporting to strategic decision-making by optimizing product profitability, mitigating supplier risks, and enhancing logistics efficiency.

## 🎯 Business Objectives
* **Cost Optimization:** Identify and reduce manufacturing and transportation costs.
* **Risk Mitigation:** Analyze supplier defect rates to enforce stringent quality control.
* **Logistics Efficiency:** Evaluate the impact of lead times and shipping modes on overall sales volume.

## 🛠️ Methodology & Tech Stack
* **Data Manipulation:** `tidyverse` (`dplyr`, `tidyr`) for advanced data wrangling, grouping, and aggregation.
* **Data Visualization:** `ggplot2` for creating intuitive, business-ready visual insights.
* **Reporting:** Actionable PowerPoint presentation designed for executive review.

## 📈 Key Strategic Insights

### 1. The Profitability Paradox
* **Cosmetics (Top Performer):** Generates the highest average profit (+14.3 AZN per unit). *Recommendation: Maintain price margins and prioritize stock allocation.*
* **Haircare (Critical Issue):** Despite healthy sales volumes, this category operates at a net loss (Avg. Profit: -2.44 AZN). *Action: Urgent renegotiation of manufacturing costs or supplier switching is required.*
* **Skincare:** High volume, but razor-thin margins (-1.73 AZN).

### 2. Supplier Quality Audit
* **High-Risk Alert:** `Supplier 5` exhibits a 2.67% defect rate, significantly above the acceptable threshold. Immediate quality audit recommended.
* **Top Tier Partner:** `Supplier 1` maintains a highly reliable 1.80% defect rate.

### 3. Transportation & Lead Time Dynamics
* Revealed a strong **negative correlation** between delivery lead times and sales volume (Avg. Lead Time: ~16 days).
* Analyzed cost-to-revenue ratios across Air, Rail, and Road transport to determine the most cost-effective routing strategies.

## 📂 Repository Structure
| File/Folder | Description |
| :--- | :--- |
| `script (df).R` | Core R script containing data cleaning, transformation, and EDA. |
| `script result (df).txt` | Statistical summaries and R console outputs. |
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
* **Loqistika Səmərəliliyi:** Çatdırılma müddətlərinin və nəqliyyat növlərinin ümumi satış həcminə təsirinin qiymətləndirilməsi.

## 🛠️ Metodologiya və Texnologiyalar
* **Məlumat Manipulyasiyası:** Məlumatların təmizlənməsi, qruplaşdırılması və yığılması üçün `tidyverse` (`dplyr`, `tidyr`).
* **Məlumatların Vizuallaşdırılması:** Biznes üçün aydın vizual nəticələr yaratmaq məqsədilə `ggplot2`.
* **Hesabat:** İdarə heyətinin baxışı üçün nəzərdə tutulmuş hərəkətə keçirilə bilən PowerPoint təqdimatı.

## 📈 Əsas Strateji Nəticələr

### 1. Mənfəət Paradoksu
* **Kosmetika (Lider):** Ən yüksək mənfəət gətirir (Vahid üçün ortalama +14.3 AZN). *Tövsiyə: Qiymət marjaları qorunmalı və ehtiyatların ayrılmasına prioritet verilməlidir.*
* **Haircare (Kritik Problem):** Yüksək satış həcminə baxmayaraq, bu kateqoriya xalis zərərlə işləyir (Ort. Mənfəət: -2.44 AZN). *Hərəkət planı: İstehsal xərclərinə təcili yenidən baxılması və ya təchizatçının dəyişdirilməsi tələb olunur.*
* **Skincare:** Yüksək satış həcmi, lakin çox cüzi mənfəət marjası (-1.73 AZN).

### 2. Təchizatçı Keyfiyyət Auditi
* **Yüksək Risk Xəbərdarlığı:** `Supplier 5` qəbul edilə bilən həddi əhəmiyyətli dərəcədə aşaraq 2.67% defekt faizi göstərir. Təcili keyfiyyət auditi tövsiyə olunur.
* **Ən Etibarlı Tərəfdaş:** `Supplier 1` 1.80% defekt faizi ilə ən yüksək etibarlılığı qoruyur.

### 3. Daşınma və Çatdırılma Müddəti Dinamikası
* Çatdırılma müddəti (Lead Time) ilə satış həcmi arasında güclü **mənfi korrelyasiya** aşkar edildi (Ortalama Çatdırılma: ~16 gün).
* Ən sərfəli marşrut strategiyalarını müəyyən etmək üçün Hava, Dəmir yolu və Quru nəqliyyatı üzrə xərc/gəlir nisbətləri analiz edildi.

## 📂 Qovluq Strukturu
| Fayl/Qovluq | Təsvir |
| :--- | :--- |
| `script (df).R` | Məlumatların təmizlənməsi, transformasiyası və analizi üçün əsas R skripti. |
| `script result (df).txt` | Statistik xülasələr və R terminalının nəticələri. |
| `Rplot*.png` | Məlumat vizuallaşdırmaları (`ggplot2`). |
| `supply_chain_presentation.pptx` | Strateji hərəkət planlarını ehtiva edən yekun biznes təqdimatı. |