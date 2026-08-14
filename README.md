# 巴西電商 Olist 數據分析與商業洞察專案 (Brazilian E-Commerce Analysis)

本專案使用公開的 Olist 巴西電商資料集，從 **SQL 資料前處理、特徵工程、探索性數據分析 (EDA)** 到 **Tableau 商業視覺化儀表板**，完整呈現電商平台的營運表現、客戶價值與物流體驗分析。

👉 **線上互動式儀表板預覽**：[Tableau Public 檢視器](https://public.tableau.com/app/profile/yi.xuan.cheng/viz/Olist_Ecommerce_Analysis_17866936579530/Olist_Ecommerce_Analysis?publish=yes)

---

## 📊 核心分析發現 (Key Insights)

1. **營運高峰與趨勢**：平台於 **2017 年 11 月**迎來顯著的促銷與交易高峰，透過 3 個月移動平均線（Moving Avg 3M）可以有效平滑季節性波動。
2. **高價值客戶貢獻**：透過 RFM 模型與 NTILE 分群，發現前 **20% 的 VIP 客戶**貢獻了高達 **53.5%** 的總營收，是平台穩健營運的關鍵基本盤。
3. **物流體驗對滿意度的影響**：分析顯示出貨延遲天數與顧客評分（Review Score）高度相關，延遲越久滿意度下滑越明顯。
4. **賣家表現與平台評分的關聯**：表現不佳的賣家（如出貨延誤率高或平均評分偏低的賣家）是拉低整體平台滿意度的關鍵隱憂，針對這類賣家建立淘汰或輔導機制將有助於提升平台服務品質。

---

## 🛠️ 專案技術與工具 (Tech Stack)
* **SQL (Data Preparation & Modeling)**：資料範圍篩選、欄位合併、RFM 分群運算 (`NTILE`)、窗口函數 (`OVER`)。
* **Tableau Public (Data Visualization)**：製作包含銷售趨勢、客戶分級與物流表現的多分頁互動式儀表板。
* **Google Colab**：SQL 查詢與邏輯開發環境。

---

## 📁 程式碼與架構說明
* `sql/` 資料夾內包含所有核心的 SQL 查詢腳本，對應不同的商業分析主題：
  - `01_clean_orders.sql`：統一資料口徑與過濾異常值。
  - `02_monthly_gmv.sql`：計算每月 GMV 與 3 個月移動平均。
  - `03_customer_tier.sql`：建構 RFM 與 VIP 客戶分級。
  - `04_order_experience.sql` & `05_review_delay_summary`&
`06_seller_performance.sql`：物流延遲與賣家表現評估。

