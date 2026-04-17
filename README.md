# Təchizat Zənciri və Loqistika Analizi (Supply Chain Analysis) 📊🚛

Bu layihənin məqsədi təchizat zəncirindəki məlumatları analiz edərək məhsul gəlirliliyi, təchizatçı performansı və loqistika xərclərini optimallaşdırmaq üçün data-əsaslı biznes qərarları formalaşdırmaqdır.

## 🛠 İstifade Edilən Texnologiyalar
* **Dil:** R Programming
* **Kitabxanalar:** `tidyverse` (məlumatların təmizlənməsi və manipulyasiyası), `ggplot2` (vizuallaşdırma)
* **Hesabat:** PowerPoint (İdarəheytəi üçün hərəkət planları ilə birlikdə)

## 📌 Əsas Nəticələr və Biznes İnsight-ları

Məlumatların analizi nəticəsində təchizat zəncirinin optimallaşdırılması üçün aşağıdakı kritik məqamlar aşkarlanmışdır:

**1. Mənfəət Paradoksu (Məhsul Kateqoriyaları üzrə)**
* **Kosmetika:** Ən gəlirli kateqoriyadır (Ortalama mənfəət: +14.3 AZN).
* **Haircare:** Satışlara baxmayaraq zərərlə işləyir (Ortalama mənfəət: -2.44 AZN). İstehsal xərclərinin təcili azaldılmasına ehtiyac var.
* **Skincare:** Ən çox satılan məhsul olsa da, mənfəət marjası çox aşağıdır (-1.73 AZN).

**2. Təchizatçı Riskinin İdarə Edilməsi (Defekt Analizi)**
* **Ən Yüksək Risk:** `Supplier 5` 2.67% defekt faizi ilə sənaye ortalamasından yuxarıdadır. Təcili keyfiyyət auditi tələb olunur.
* **Ən Etibarlı:** `Supplier 1` cəmi 1.80% defekt faizi ilə ən stabil təchizatçıdır.

**3. Loqistika və Satış Əlaqəsi**
* Satış həcmi və "Lead Time" (çatdırılma müddəti) arasında **mənfi korrelyasiya** müşahidə edildi. Çatdırılma müddəti uzandıqca satışlar azalır (Orta lead time: 15.96 gün).
* Hava, Dəmir yolu və Quru nəqliyyat növləri arasında xərc/gəlir marjaları analiz edilmişdir.

## 📁 Qovluğun Strukturu
* `script (df).R` - Bütün təmizləmə, qruplaşdırma və vizuallaşdırma kodlarını ehtiva edən R skripti.
* `script result (df).txt` - R terminalından alınmış statistik xülasələr və konsol çıxışları.
* `Rplot*.png` - `ggplot2` vasitəsilə yaradılmış məlumat vizuallaşdırmaları.
* `supply_chain_presentation.pptx` - Məlumatların vizual hekayəsini və biznes üçün hərəkət planlarını (Action Plans) göstərən təqdimat faylı.

---
*Məlumat analitikası və təchizat zəncirinin idarəedilməsi prinsipləri əsasında hazırlanmışdır.*