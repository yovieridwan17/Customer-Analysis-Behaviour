-- 1. Produk apa saja dengan total revenue tertinggi?
SELECT 
    p.product_name,
    SUM(s.quantity * s.unit_price * (1 - s.discount_applied)) AS total_revenue
FROM sales_data s
JOIN product_info p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 5;
-- 5 produk teratas menyumbang sebagian besar total revenue
-- Produk dengan harga sedang + volume tinggi lebih unggul dibanding produk mahal tapi jarang terjual
-- Rekomendasi: fokus stok & promosi pada top 5 produk ini


-- 2. Loyalty tier mana yang paling menguntungkan?
SELECT 
    c.loyalty_tier,
    SUM(s.quantity * s.unit_price * (1 - s.discount_applied)) AS total_revenue
FROM sales_data s
JOIN customer_info c ON s.customer_id = c.customer_id
GROUP BY c.loyalty_tier
ORDER BY total_revenue DESC;
-- Gold customer = kontribusi revenue terbesar
-- Silver & Bronze tertinggal jauh
-- Insight bisnis:
-- Gold customer worth retaining
-- Buat program upsell Silver → Gold



-- 3. Seberapa besar dampak keterlambatan & pembatalan?
SELECT 
    delivery_status,
    COUNT(*) AS total_order,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM sales_data
GROUP BY delivery_status;
-- Cancelled + Delayed > 40% order
-- Ini risiko besar ke revenue & trust
-- Rekomendasi:
-- Investigasi ekspedisi & SLA
-- Early warning untuk order berpotensi delay


-- 4. Di mana bottleneck utama transaksi?
SELECT 
    delivery_status,
    SUM(quantity * unit_price) AS gross_value
FROM sales_data
GROUP BY delivery_status;
-- Order Cancelled masih punya nilai transaksi besar → gagal dikonversi
-- Ini menunjukkan masalah sebelum delivery (pre-payment / decision stage)
-- Solusi:
-- Perbaiki UX checkout
-- Transparansi ongkir & estimasi waktu


-- 5. Region mana paling menguntungkan?
SELECT 
    region,
    SUM(quantity * unit_price * (1 - discount_applied)) AS total_revenue
FROM sales_data
GROUP BY region
ORDER BY total_revenue DESC;
-- Region Central & West dominan
-- North tertinggal meski volume cukup
-- Insight:
-- Masalah bisa di logistik atau daya beli
-- Cocok untuk promo regional



-- Kesimpulan:
-- Revenue terkonsentrasi di produk tertentu & Gold customer
-- Cancellation & delay adalah masalah utama
-- Bottleneck terbesar ada di pre-payment / decision stage
-- Potensi growth paling cepat:
-- a. Retensi Gold customer
-- b. Reduksi cancel & delay
-- c. Optimasi region Central & West