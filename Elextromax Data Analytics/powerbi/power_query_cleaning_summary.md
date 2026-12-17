# Power BI ETL & Indonesian → English Translation Guide

This document explains (1) the **Power Query (M) data-cleaning pipeline** executed inside [`ElektroMax_Sales_Dashboard.pbit`](ElektroMax_Sales_Dashboard.pbit) on the raw dirty workbook (`dataset_elektronik_dirty.xlsx`), and (2) the **complete Indonesian → English translation dictionary** bridging the Power BI template schema with the translated English CSV dataset in [`../data/`](../data/) and SQL scripts in [`../sql/`](../sql/).

---

## 1. Power Query (M) Data Cleaning Summary

Raw source data (`dataset_elektronik_dirty.xlsx`, 7 sheets) contained real-world data quality defects that were systematically cleaned in Power Query before loading into the Star Schema:

| Table (EN / ID) | Raw Issues Found | Power Query (M) Transformation Applied | Clean Result |
|---|---|---|---|
| `fact_sales` / `FACT_PENJUALAN` | 20 duplicate `penjualan_id` rows (56,748 raw); 27 messy `metode_bayar` variants (`Q-RIS`, `qris`, `K. Kredit`, `transfer bank`, `Tunai `, `CC`, etc.); 12 inconsistent `status_transaksi` labels (`Selesai`, `Done`, `Sukses`, `Complete`, `Retur`, `Dikembalikan`, etc.) | Deduplicated on `penjualan_id`; standardized payment methods via conditional mapping into 5 categories; standardized statuses into 3 categories; enforced `Currency.Type` with `id-ID` locale | **56,728** unique orders, 5 clean payment methods, 3 clean statuses |
| `dim_products` / `DIM_PRODUK` | 1 duplicate `produk_id` (31 raw); 22 casing/whitespace variants in `merek` (`lg`, `LG`, `SAMSUNG`, `Sharp `, `PANASONIC`); 2 null `subkategori` rows | Deduplicated on `produk_id`; imputed `null` subcategory as `Microwave`; standardized all brand names; removed error rows; typed prices as `Currency.Type` | **30** clean SKUs across **12** brands & **8** subcategories |
| `dim_time` / `DIM_WAKTU` | Mixed data types in `is_weekend` (`0`, `1`, `"Tidak"`, `"Ya"`); Indonesian date format strings | Deduplicated on `waktu_id`; parsed `tanggal` using `id-ID` locale; standardized weekend flag | **1,096** continuous calendar days (2023–2025) |
| `dim_customers` / `DIM_PELANGGAN` | 8 messy casing variants in `segmen` (`REGULAR`, `GOLD`, `SILVER`, `PLATINUM`); inconsistent city casing (`jakarta pusat`, `MEDAN`) | Deduplicated on `pelanggan_id`; normalized segments into 4 tiers (`Regular`, `Silver`, `Gold`, `Platinum`); standardized city names; parsed birth dates (`id-ID`) | **521** customer records (520 members + 1 Walk-in bucket) |
| `dim_stores` / `DIM_TOKO` | Potential duplicate IDs / blank trailing rows; datetime timestamps on `tgl_buka` | Deduplicated on `toko_id`; converted `tgl_buka` to `Date`; stripped blank rows | **10** active retail branches across **4** regions |
| `dim_employees` / `DIM_KARYAWAN` | Datetime timestamps on `tgl_bergabung`; blank row safeguard | Deduplicated on `karyawan_id`; typed `tgl_bergabung` as `Date`; removed blank rows | **30** active store staff |
| `dim_promotions` / `DIM_PROMOSI` | Datetime timestamps on campaign dates; blank row safeguard | Deduplicated on `promosi_id`; typed `tgl_mulai` & `tgl_selesai` as `Date` (`id-ID`); removed blank rows | **18** promo records (17 campaigns + `No Promotion`) |

---

## 2. Power BI Template (`Penjualan.pbit`) → English Translation Dictionary

Because `.pbit` templates bind visual JSON definitions directly to internal column identifiers from the original Indonesian Excel source, the visual page headers and DAX measures were updated to English while the underlying table/column names remain in Indonesian. Use this translation reference when opening [`ElektroMax_Sales_Dashboard.pbit`](ElektroMax_Sales_Dashboard.pbit):

### Table & Column Mapping

| Power BI Table (ID) | English Dataset / SQL Table | Key Column Translations (ID → EN) |
|---|---|---|
| `FACT_PENJUALAN` | `fact_sales` | `penjualan_id` → `sales_id`, `kuantitas` → `quantity`, `harga_satuan` → `unit_price`, `total_harga` → `total_price`, `diskon_persen` → `discount_pct`, `diskon_nominal` → `discount_amount`, `total_neto` → `net_total`, `hpp` → `cogs`, `metode_bayar` → `payment_method`, `status_transaksi` → `transaction_status` |
| `DIM_PRODUK` | `dim_products` | `produk_id` → `product_id`, `nama_produk` → `product_name`, `kategori` → `category`, `subkategori` → `subcategory`, `merek` → `brand`, `harga_normal` → `regular_price`, `harga_pokok` → `cost_price` |
| `DIM_WAKTU` | `dim_time` | `waktu_id` → `time_id`, `tanggal` → `date`, `hari` → `day`, `bulan` → `month`, `nomor_bulan` → `month_number`, `kuartal` → `quarter`, `tahun` → `year`, `is_harbol` → `is_online_sale_day`, `is_libur_nasional` → `is_national_holiday` |
| `DIM_PELANGGAN` | `dim_customers` | `pelanggan_id` → `customer_id`, `nama_pelanggan` → `customer_name`, `jenis_kelamin` → `gender`, `kelompok_umur` → `age_group`, `kota` → `city`, `segmen` → `segment` |
| `DIM_TOKO` | `dim_stores` | `toko_id` → `store_id`, `nama_toko` → `store_name`, `tipe_toko` → `store_type`, `wilayah` → `area`, `luas_m2` → `area_sqm`, `target_bulanan` → `monthly_target` |
| `DIM_KARYAWAN` | `dim_employees` | `karyawan_id` → `employee_id`, `nik` → `employee_code`, `nama_karyawan` → `employee_name`, `jabatan` → `position`, `departemen` → `department`, `status_kerja` → `employment_status` |
| `DIM_PROMOSI` | `dim_promotions` | `promosi_id` → `promotion_id`, `nama_promosi` → `promotion_name`, `tipe_promosi` → `promotion_type`, `nilai_diskon_pct` → `discount_pct`, `min_pembelian` → `min_purchase` |

### Categorical Value Translation

| Field | Indonesian Value (in `.pbit`) | English Translation (in CSV / SQL / Reports) |
|---|---|---|
| **Subcategory** | `Televisi`, `Kulkas`, `Mesin Cuci` | `Television`, `Refrigerator`, `Washing Machine` |
| **Payment Method** | `Tunai`, `Transfer Bank`, `Kartu Kredit`, `Cicilan 0%`, `QRIS` | `Cash`, `Bank Transfer`, `Credit Card`, `0% Installment`, `QRIS` |
| **Transaction Status** | `Done` / `Selesai`, `Return` / `Retur`, `Pending` | `Completed`, `Returned`, `Pending` |
| **Gender** | `Laki-laki`, `Perempuan` | `Male`, `Female` |
| **Area** | `Jawa`, `Sumatera`, `Sulawesi` | `Java`, `Sumatra`, `Sulawesi` |
| **Customer** | `Walk-in` / `Pelanggan Umum` | `Walk-in Customer` (`customer_id = 1`) |
| **Legacy Measure Refs** | `Total Omset`, `Jumlah Transaksi`, `%Retur` | `Total Revenue`, `Total Transaction`, `% Return Rate` |
