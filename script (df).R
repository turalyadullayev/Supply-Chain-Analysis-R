# Supply Chain & Logistics Analytics
# Run from the repository root: Rscript "script (df).R"
# Requires ggplot2 for plots (install.packages("ggplot2")).

df <- read.csv("supply_chain_data.csv", check.names = FALSE)
required <- c("SKU", "Product type", "Price", "Manufacturing costs",
              "Number of products sold", "Revenue generated", "Lead times",
              "Transportation modes", "Shipping costs", "Supplier name", "Defect rates")
stopifnot(all(required %in% names(df)), !anyNA(df[required]),
          !anyDuplicated(df$SKU), nrow(df) > 1)

cat("Rows:", nrow(df), "| Columns:", ncol(df), "| Missing values:", sum(is.na(df)), "\n")
cat("Duplicate SKU:", anyDuplicated(df$SKU), "\n")

# Price minus manufacturing cost is an unweighted difference, not net profit.
df$"Price cost difference" <- df$Price - df$"Manufacturing costs"
sales_summary <- aggregate(df$"Number of products sold",
                           list("Product type" = df$"Product type"), sum)
names(sales_summary)[2] <- "Total sales"
print(sales_summary[order(-sales_summary$"Total sales"), ], row.names = FALSE)

price_summary <- aggregate(df[c("Revenue generated", "Price cost difference")],
                            list("Product type" = df$"Product type"), mean)
names(price_summary)[2:3] <- c("Avg revenue", "Avg price cost difference")
print(price_summary, row.names = FALSE)

logistics_analysis <- aggregate(df[c("Shipping costs", "Revenue generated")],
                                 list("Transportation modes" = df$"Transportation modes"), mean)
names(logistics_analysis)[2:3] <- c("Avg Shipping Cost", "Avg Revenue")
logistics_analysis$"Usage Count" <- as.integer(table(df$"Transportation modes")[logistics_analysis$"Transportation modes"])
print(logistics_analysis, row.names = FALSE)

supplier_analysis <- aggregate(df$"Defect rates",
                                list("Supplier name" = df$"Supplier name"), mean)
names(supplier_analysis)[2] <- "Avg Defect Rates"
supplier_analysis$"SKU count" <- as.integer(table(df$"Supplier name")[supplier_analysis$"Supplier name"])
supplier_analysis <- supplier_analysis[order(-supplier_analysis$"Avg Defect Rates"), ]
avg_defect <- mean(df$"Defect rates")
print(supplier_analysis, row.names = FALSE)
cat(sprintf("Mean defect rate: %.4f%% | minimum: %.4f%% | maximum: %.4f%%\n",
            avg_defect, min(df$"Defect rates"), max(df$"Defect rates")))

# Lead times is the column in the original scatter plot; Lead time is distinct.
lead_sales_cor <- cor(df$"Lead times", df$"Number of products sold", method = "pearson")
cat(sprintf("Lead times vs units sold (Pearson r, n=%d): %.8f\n", nrow(df), lead_sales_cor))
cat(sprintf("Lead times: mean %.2f, min %d, max %d\n", mean(df$"Lead times"), min(df$"Lead times"), max(df$"Lead times")))
cat(sprintf("Units sold: mean %.2f, min %d, max %d\n", mean(df$"Number of products sold"), min(df$"Number of products sold"), max(df$"Number of products sold")))

# The calculations above can run independently of the plotting dependency.
if (Sys.getenv("SUPPLY_CHAIN_STATS_ONLY") != "1") {
  library(ggplot2)

  p1 <- ggplot(sales_summary, aes(x = `Product type`, y = `Total sales`, fill = `Product type`)) +
    geom_col() + theme_minimal() +
    labs(title = "Kateqoriyalara görə toplam satış həcmi", x = "Məhsul tipi", y = "Satış sayı")

  p2 <- ggplot(df, aes(x = `Product type`, y = `Price cost difference`, fill = `Product type`)) +
    geom_boxplot() +
    geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
    theme_light() +
    labs(title = "Qiymətlə istehsal xərci arasındakı fərq",
         subtitle = "Sıfırdan aşağı: istehsal xərci qiymətdən yüksəkdir",
         x = "Məhsul tipi", y = "Qiymət – istehsal xərci")

  p3 <- ggplot(logistics_analysis, aes(x = `Transportation modes`, y = `Avg Shipping Cost`, fill = `Transportation modes`)) +
    geom_col() + theme_minimal() +
    labs(title = "Nəqliyyat növlərinə görə orta daşınma xərci", x = "Nəqliyyat növü", y = "Orta xərc")

  p4 <- ggplot(supplier_analysis, aes(x = reorder(`Supplier name`, -`Avg Defect Rates`), y = `Avg Defect Rates`, fill = `Supplier name`)) +
    geom_col() +
    geom_hline(yintercept = avg_defect, linetype = "dotted", color = "black", linewidth = 1) +
    theme_minimal() +
    labs(title = "Təchizatçılara görə orta qüsur faizi", subtitle = sprintf("Nöqtəli xətt: dataset ortalaması %.2f%%", avg_defect),
         x = "Təchizatçı adı", y = "Orta qüsur (%)", fill = "Təchizatçılar")

  p5 <- ggplot(df, aes(x = `Lead times`, y = `Number of products sold`, color = `Product type`)) +
    geom_point(size = 3, alpha = 0.6) +
    geom_smooth(aes(group = 1), method = "lm", formula = y ~ x, color = "black", se = FALSE) +
    theme_minimal() +
    labs(title = "Çatdırılma müddəti və satış həcmi", subtitle = sprintf("Pearson r = %.4f (n = %d)", lead_sales_cor, nrow(df)),
         x = "Çatdırılma müddəti (gün)", y = "Satılan məhsul sayı")

  plots <- list(p1, p2, p3, p4, p5)
  filenames <- c("Rplot.png", "Rplot01.png", "Rplot02.png", "Rplot03.png", "Rplot04.png")
  for (i in seq_along(plots)) {
    ggsave(filenames[i], plots[[i]], width = 8, height = 4.2, units = "in", dpi = 150)
  }
}
