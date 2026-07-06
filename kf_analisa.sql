with data_tabel as(
  SELECT 
   trans.transaction_id,
    trans.date,
    trans.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating as rating_cabang,
    trans.customer_name,
    trans.product_id,
    prod.product_name,
    prod.price as actual_price,
    trans.discount_percentage,
    trans.rating as rating_transaksi,
  
    CASE
      WHEN prod.price <= 50000 THEN 0.10
      WHEN prod.price > 50000 AND prod.price <= 100000 THEN 0.15
      WHEN prod.price > 100000 AND prod.price <= 300000 THEN 0.20
      WHEN prod.price > 300000 AND prod.price <= 500000 THEN 0.25
      WHEN prod.price > 500000 THEN 0.30
    END AS persentase_gross_laba,
    prod.price * (1 - trans.discount_percentage) AS nett_sales
  FROM 
    `rakamin-kf-analytics-500714.kimia_farma.kf_final_transaction` AS trans
  JOIN 
    `rakamin-kf-analytics-500714.kimia_farma.kf_kantor_cabang` AS kc
    ON trans.branch_id = kc.branch_id
  JOIN 
    `rakamin-kf-analytics-500714.kimia_farma.kf_product` AS prod
    ON trans.product_id = prod.product_id
  JOIN 
    `rakamin-kf-analytics-500714.kimia_farma.kf_inventory` AS inv
    ON trans.branch_id = inv.branch_id AND trans.product_id = inv.product_id
)
SELECT 
  *,
  (nett_sales * persentase_gross_laba) AS nett_profit
FROM 
  data_tabel;