 # SQL Analysis Portfolio

ECサイトの売上・顧客・商品分析を題材に、SQL学習の内容をポートフォリオとして整理したリポジトリです。  
SQLite を用いて、売上集計、顧客セグメント分析、リピート顧客分析、商品ランキング、未購入顧客抽出、リテンション分析、パフォーマンス改善の基礎までを扱っています。

## 使用技術

- SQL
- SQLite
- VS Code

## テーブル構成

### customers
顧客情報を管理するテーブル

- customer_id
- customer_name
- signup_date

### products
商品マスタを管理するテーブル

- product_id
- product_name
- category
- price

### orders
注文情報を管理するテーブル

- order_id
- customer_id
- order_date

### order_items
注文明細を管理するテーブル

- order_item_id
- order_id
- product_id
- quantity
- sales_amount

## 作成したSQL

### 01_sales_summary.sql
カテゴリ別の売上金額と販売数量を集計するSQL

### 02_customer_segmentation.sql
顧客ごとの累計購入金額と注文回数を算出し、CASE式で顧客ランクを分類するSQL

### 03_repeat_customers.sql
自己結合を使って、2回以上注文している顧客を抽出するSQL

### 04_top_products.sql
HAVING句を使って、売上が一定以上の商品を抽出するSQL

### 05_product_sales_rank.sql
ウィンドウ関数 `RANK()` を使って、商品売上ランキングやカテゴリ別ランキングを作成するSQL

### 06_inactive_customers.sql
集合演算 `EXCEPT` および `LEFT JOIN ... IS NULL` を使って、注文したことがない顧客を抽出するSQL

### 07_retention_analysis.sql
初回注文日と再購入日をもとに、再購入した顧客を分析するS

## 実行環境の作成方法

### 1. SQLiteデータベースを作成
```bash
sqlite3 portfolio.db
2. テーブル作成
.read schema.sql
3. サンプルデータ投入
.read sample_data.sql
4. SQL実行例
.read queries/01_sales_summary.sql
