

#package activate
library(tidyverse)

#cehcking columns
colnames(df)

#checking structure
str(df)
summary(df)  #statistical check

#transform categorical some columns to factor
df$`Product type` <- as.factor(df$`Product type`)
df$`Supplier name` <- as.factor(df$`Supplier name`)
df$`Inspection results` <- as.factor(df$`Inspection results`)

#check NA quantity
sum(is.na(df))

#create profit column
df <- 
  df %>%
  mutate(Profit = df$Price - df$`Manufacturing costs`)

#calculate total sales by product type and rank them
df %>%
  group_by(`Product type`) %>%
  summarise(`Total sales` = sum(`Number of products sold`)) %>%
  arrange(desc(`Total sales`))

#compare profit and revenue
df %>% 
  group_by(`Product type`) %>%
  summarise(
    `Avg revenue` = mean(`Revenue generated`),
    `Avg profit` = mean(Profit)
  )

#general average defect percentage
mean(df$`Defect rates`)

             #sales summary visualization

#create sales summary table
sales_summary <- df %>% 
  group_by(`Product type`) %>%
  summarise(`Total sales` = sum(`Number of products sold`))

#visualization
ggplot(sales_summary, aes(x = `Product type`, y = `Total sales`, fill = `Product type`)) +
  geom_col() +
  theme_minimal() +
  labs(title = "Kateqoriyalara göre toplam satıs hecmi", x = "Mehsul tipi", y = "Satis sayi")

#profit distribution with boxplot
ggplot(df, aes(x = `Product type`, y = Profit, fill = `Product type`)) +
  geom_boxplot() +
  geom_hline(yintercept = 0, linetype = "dashed", color = "red") + 
  theme_light() + 
  labs(title = "Menfeet marjasinin paylanmasi", subtitle = "Qirmizi xettin alti zerer demekdir", x = "Mehsul tipi", y = "Menfeet")

#grouping logistics costs by transportation mode
logistics_analysis <- df %>%
  group_by(`Transportation modes`) %>%
  summarise(
    `Avg Shipping Cost` = mean(`Shipping costs`),
    `Avg Revenue` = mean(`Revenue generated`),
    `Usage Count` = n()
  )
print(logistics_analysis)

#visualizing average shipping costs by transportation mode
ggplot(logistics_analysis, aes(x = `Transportation modes`, y = `Avg Shipping Cost`, fill = `Transportation modes`)) +
  geom_col() +
  theme_minimal() +
  labs(title = "Neqliyyat novlerine gore orta dasima xerci",
       x = "Neqliyyat novu", y = "Orta xerc")

#supplier quality metrics
supplier_anaylsis <- df %>%
  group_by(`Supplier name`) %>%
  summarise(
    `Avg Defect Rates` = mean(`Defect rates`, na.rm = TRUE),
    `Product quantity` = n()
  ) %>%
  arrange(desc(`Avg Defect Rates`))
print(supplier_anaylsis)


#visualizing supplier's defect rates

#firstly calculate average defect rate

avg_defect <- mean(df$`Defect rates`, na.rm = TRUE)

#then visualize

ggplot(supplier_anaylsis, aes(x = reorder(`Supplier name`, - `Avg Defect Rates`), y = `Avg Defect Rates`, fill = `Supplier name`)) + 
  geom_col() +
  geom_hline(yintercept = avg_defect, linetype = "dotted", color = "black", size = 1) +
  theme_minimal() +
  labs(
    title = "Techizatcilara gore orta defekt faizi",
    subtitle = paste("Noqteli xett umumi orta defekti gosterir:", round(avg_defect,2), "%"),
    x = "Techizatci adi",
    y = "Orta defekt (%)",
    fill = "Techizatcilar"
  )


#visualize correlation between Lead Time and Sales (Scatter Plot)
ggplot(df, aes(x = `Lead times`, y = `Number of products sold`, color = `Product type`)) +
  geom_point(size = 3, alpha = 0.6) +
  geom_smooth(method = "lm", color = "black", se = FALSE) + 
  theme_minimal() +
  labs(
    title = "Sifaris muddeti (Lead times) ve Satis hecmi", 
    x = "Catdirilma muddeti (Gun)",
    y = "Satilan mehsul sayi"
  )


















