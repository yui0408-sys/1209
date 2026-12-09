Word → R Markdown 練習文件
================

- [使用說明](#使用說明)
- [1. 研究目的](#1-研究目的)
- [2. 分析流程](#2-分析流程)
- [3. 示範資料](#3-示範資料)
- [4. R 程式碼](#4-r-程式碼)
- [5. 結果討論](#5-結果討論)

*練習目標：將 Word 的標題、粗體、編號、表格與 R 程式碼轉成可執行的 .Rmd*

# 使用說明

請先直接在這份 Word
文件中練習修改文字、粗體、編號與程式碼。完成後，將文件另存為
`.docx`，再交給 ChatGPT 協助轉換成 R Markdown。

# 1. 研究目的

本練習示範如何使用 R 語言進行簡單的基因表現資料整理與視覺化。

**主要目的：**比較 Control 與 Treatment
兩組樣本的基因表現量，並產生圖表與摘要表格。

# 2. 分析流程

1.  載入 R 套件與示範資料。
2.  檢查資料欄位與缺失值。
3.  計算每個基因在兩組中的平均表現量。
4.  繪製基因表現長條圖。
5.  輸出摘要表格。

# 3. 示範資料

下表為虛構的基因表現資料。每一列代表一個基因，每一組包含三個樣本。

| Gene  | Control_1 | Control_2 | Control_3 | Treat_1 | Treat_2 | Treat_3 |
|:------|:---------:|:---------:|:---------:|:-------:|:-------:|:-------:|
| TP53  |    8.2    |    8.5    |    8.1    |   9.1   |   9.4   |   9.2   |
| BRCA1 |    7.4    |    7.6    |    7.5    |   8.0   |   8.2   |   8.1   |
| MKI67 |    5.1    |    5.3    |    5.2    |   7.2   |   7.5   |   7.4   |
| ESR1  |    9.0    |    8.8    |    9.1    |   6.8   |   6.9   |   6.7   |
| EGFR  |    4.5    |    4.7    |    4.6    |   6.0   |   6.2   |   6.1   |

# 4. R 程式碼

以下為轉換後的完整 R
程式碼區塊，執行時會載入所需套件、建立範例資料、計算各基因在兩組中的平均表現量（`Mean_Expression`）與標準差（`SD`），並輸出摘要表格與分組長條圖。

``` r
# Load packages
library(ggplot2)
library(dplyr)
library(tidyr)

# Create example data
expr <- data.frame(
  Gene = c("TP53", "BRCA1", "MKI67", "ESR1", "EGFR"),
  Control_1 = c(8.2, 7.4, 5.1, 9.0, 4.5),
  Control_2 = c(8.5, 7.6, 5.3, 8.8, 4.7),
  Control_3 = c(8.1, 7.5, 5.2, 9.1, 4.6),
  Treat_1   = c(9.1, 8.0, 7.2, 6.8, 6.0),
  Treat_2   = c(9.4, 8.2, 7.5, 6.9, 6.2),
  Treat_3   = c(9.2, 8.1, 7.4, 6.7, 6.1)
)

# Reshape data and calculate group means
long_data <- expr %>%
  pivot_longer(
    cols = -Gene,
    names_to = "Sample",
    values_to = "Expression"
  ) %>%
  mutate(
    Group = ifelse(grepl("^Control", Sample), "Control", "Treatment")
  )

summary_data <- long_data %>%
  group_by(Gene, Group) %>%
  summarise(
    Mean_Expression = mean(Expression),
    SD = sd(Expression),
    .groups = "drop"
  )

print(summary_data)
```

    ## # A tibble: 10 × 4
    ##    Gene  Group     Mean_Expression     SD
    ##    <chr> <chr>               <dbl>  <dbl>
    ##  1 BRCA1 Control              7.5  0.1000
    ##  2 BRCA1 Treatment            8.1  0.1000
    ##  3 EGFR  Control              4.6  0.100 
    ##  4 EGFR  Treatment            6.1  0.100 
    ##  5 ESR1  Control              8.97 0.153 
    ##  6 ESR1  Treatment            6.8  0.100 
    ##  7 MKI67 Control              5.2  0.100 
    ##  8 MKI67 Treatment            7.37 0.153 
    ##  9 TP53  Control              8.27 0.208 
    ## 10 TP53  Treatment            9.23 0.153

``` r
# Plot gene expression
ggplot(summary_data,
       aes(x = Gene, y = Mean_Expression, fill = Group)) +
  geom_col(position = "dodge") +
  theme_bw() +
  labs(
    title = "Mean Gene Expression",
    x = "Gene",
    y = "Mean expression"
  )
```

![](Word_to_RMarkdown_Practice_files/figure-gfm/gene-expression-analysis-1.png)<!-- -->

> **說明（摘要表格美化選用）：**上述程式已保留原始 `print(summary_data)`
> 邏輯。若希望在 GitHub 報告中以 Markdown
> 表格形式呈現摘要結果，可於本機環境安裝 `knitr` 後改用
> `knitr::kable(summary_data, digits = 3)` 輸出。

# 5. 結果討論

當 R 程式成功執行後，應該在報告中看到：

- 一張比較五個基因在 Control 與 Treatment 組平均表現量的長條圖。
- 一張包含 `Gene`、`Group`、`Mean_Expression` 與 `SD` 欄位的摘要表格。
- 程式碼執行結果與必要的文字說明。

*(註：本 `.Rmd` 檔案由轉換工具生成，實際圖表與統計數值將於本機執行 Knit
後自動產生。)*
