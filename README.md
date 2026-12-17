# iDempiere Vietnamese Translation Pack (`vi_VN`)

Gói Việt hóa toàn bộ giao diện và Từ điển ứng dụng (Application Dictionary) của **iDempiere ERP** sang **Tiếng Việt (`vi_VN`)**, theo chuẩn thuật ngữ ERP/kế toán Việt Nam (Thông tư 200/133), kèm danh sách **34 tỉnh/thành phố Việt Nam sau sáp nhập 2025** (Nghị quyết 202/2025/QH15).

> **English summary:** Community Vietnamese (`vi_VN`) language pack for iDempiere ERP — 74 `*_Trl_vi_VN.xml` tables (29,564 entries), PostgreSQL scripts to enable `vi_VN` and load Vietnam's 34 provinces/cities (2025 administrative reform), and Vietnamese password-rule messages. Download the ready-to-import `vi_VN.zip` from **Releases** and import via **Translation Import/Export**.

## Thành phần

| Đường dẫn | Mô tả |
|---|---|
| `vi_VN.zip` *(tải ở mục [Releases](../../releases))* | Gói nén sẵn toàn bộ **74 file** `*_Trl_vi_VN.xml` (29.564 giá trị; tên riêng, ký hiệu và mã được giữ nguyên gốc) — dùng để nhập trực tiếp vào iDempiere. |
| `data/vi_VN/` | Thư mục chứa từng file `*_Trl_vi_VN.xml` riêng lẻ (dễ rà soát và mở Pull Request chỉnh sửa). |
| `sql/01_enable_vi_VN.sql` | Script SQL (PostgreSQL) kích hoạt ngôn ngữ `vi_VN` (`IsSystemLanguage='Y'`, `IsLoginLocale='Y'`, định dạng ngày `dd/MM/yyyy`, dấu phẩy thập phân). |
| `sql/02_vn_regions_2025.sql` | Script SQL (PostgreSQL) nạp **34 tỉnh/thành phố Việt Nam** sau sáp nhập theo Nghị quyết 202/2025/QH15 vào `C_Region` & `C_Region_Trl`. |
| `sql/03_vn_address_format.sql` | Script SQL (PostgreSQL) thêm ô Tỉnh/Thành phố vào form nhập và dòng địa chỉ in của Việt Nam. |
| `sql/04_vn_wards_2026.sql` | Script SQL (PostgreSQL) nạp **3.321 phường/xã/đặc khu** (dữ liệu đến 20/09/2026) kèm mã bưu chính vào `C_City`. Nguồn: [thanglequoc/vietnamese-provinces-database](https://github.com/thanglequoc/vietnamese-provinces-database) v5.2.0, giấy phép MIT (xem `THIRD-PARTY-NOTICES.md`). |
| `sql/05_tax_rate_label.sql` | Script SQL (PostgreSQL) giữ nhãn **Thuế suất** cho ô `Rate` của thuế, để bước đồng bộ thuật ngữ không đổi lại thành "Tỷ giá". |
| `data/gardenworld/vi_VN/` | Nhãn tiếng Việt cho mẫu in đơn hàng, hóa đơn và phiếu xuất kho của doanh nghiệp demo **GardenWorld**. Không nằm trong `vi_VN.zip`. |
| `properties/vtpassword_messages_vi.properties` | Thông báo quy tắc mật khẩu bằng tiếng Việt (đặt vào `org.adempiere.base/src/org/compiere/model/` nếu build từ mã nguồn). |
| `GLOSSARY.md` | Bảng thuật ngữ chuẩn hóa EN → VI dùng xuyên suốt gói dịch. |
| `tools/review.py` | Công cụ kiểm tra XML/placeholder, tra cứu thuật ngữ, xuất CSV đối chiếu EN–VI và đóng gói `vi_VN.zip`. |

## Hướng dẫn cài đặt vào iDempiere

### Bước 1: Kích hoạt ngôn ngữ Tiếng Việt (`vi_VN`)
Chọn **1 trong 2 cách**:
- **Cách A (trên giao diện):** Đăng nhập bằng quyền **System Administrator** → mở cửa sổ **System Admin → General Rules → System Rules → Language** → tìm `vi_VN` (Vietnamese (Vietnam)) → tích chọn **System Language** và **Login Locale**, thiết lập **Date Pattern** = `dd/MM/yyyy`, **Time Pattern** = `HH:mm:ss`, bỏ chọn **Decimal Point** (nếu muốn dùng dấu phẩy `,` cho thập phân) → **Save**.
- **Cách B (chạy SQL trên PostgreSQL):**
  ```bash
  psql -U adempiere -d idempiere -f sql/01_enable_vi_VN.sql
  ```

### Bước 2: Khởi tạo bản ghi dịch trong CSDL
1. Trong cửa sổ **Language**, chọn dòng `vi_VN`.
2. Nhấn nút **Language Maintenance** → chọn **Add Missing Translations** → nhấn **OK**.

### Bước 3: Nhập bộ bản dịch `vi_VN.zip`
1. Tải `vi_VN.zip` từ trang **[Releases](../../releases)** (hoặc tự đóng gói bằng `python3 tools/review.py pack`).
2. Mở cửa sổ **System Admin → General Rules → System Rules → Translation Import/Export**.
3. Chọn:
   - **Client**: chọn doanh nghiệp (hoặc để trống để áp dụng cho System).
   - **Language**: `Vietnamese (Vietnam)` (`vi_VN`).
   - **Table**: để trống (để nhập tất cả các bảng).
   - **Import Mode**: `Update` (hoặc `Merge`).
4. Nhấn **Import** và chọn file `vi_VN.zip`.

### Bước 4: (Tùy chọn) Nạp tỉnh/thành phố, phường/xã và mẫu địa chỉ Việt Nam
Sao lưu CSDL trước, rồi chạy **đúng thứ tự** (chạy lại nhiều lần vẫn an toàn):
```bash
psql -U adempiere -d idempiere -f sql/02_vn_regions_2025.sql
psql -U adempiere -d idempiere -f sql/03_vn_address_format.sql
psql -U adempiere -d idempiere -f sql/04_vn_wards_2026.sql
```
- iDempiere không có ô phường/xã riêng nên phường/xã nằm ở ô **Thành phố**. Chọn tỉnh trước, rồi gõ tên phường/xã để hiện gợi ý.
- Tên lưu dạng `Cầu Giấy (Phường)` vì iDempiere chỉ tìm theo phần đầu của tên.
- Form địa chỉ không tự điền mã bưu chính.

(Tùy chọn) Nạp nhãn mẫu in đơn hàng, hóa đơn và phiếu xuất kho của GardenWorld, dừng server trước khi chạy:
```bash
sh $IDEMPIERE_HOME/utils/RUN_TrlImport.sh vi_VN /đường-dẫn-đầy-đủ/idempiere-vi_VN/data/gardenworld/vi_VN
```

> Chứng từ in theo **ngôn ngữ của đối tác**. Muốn in tiếng Việt, đặt **Ngôn ngữ** của đối tác là `Vietnamese (Vietnam)`.

### Bước 5: Đồng bộ thuật ngữ & làm mới bộ nhớ đệm
Chạy script này **trước** khi đồng bộ. iDempiere dùng chung chữ `Rate` cho thuế suất và tỷ giá, nếu bỏ qua thì ô thuế suất sẽ hiện "Tỷ giá":
```bash
psql -U adempiere -d idempiere -f sql/05_tax_rate_label.sql
```
1. Chạy tiến trình **System Admin → General Rules → System Rules → Synchronize Terminology** (đồng bộ tên phần tử `AD_Element` sang các cửa sổ, thẻ, cột, trường, tham số).
2. Chạy **Cache Reset** (hoặc khởi động lại dịch vụ iDempiere).
3. Đăng xuất, ở màn hình đăng nhập chọn ngôn ngữ **Tiếng Việt** và đăng nhập lại.

## Kiểm tra, đóng góp & tái đóng gói

Chào đón mọi đóng góp sửa thuật ngữ qua Pull Request! Sau khi chỉnh sửa các file trong `data/vi_VN/*.xml`, chạy:

```bash
python3 tools/review.py check                  # Kiểm tra hợp lệ XML, placeholder, thiếu dịch
python3 tools/review.py search "Sales Order"   # Tra cứu nhanh thuật ngữ Anh/Việt
python3 tools/review.py export review.csv      # Xuất bảng đối chiếu EN–VI để mở bằng Excel/Numbers
python3 tools/review.py pack                   # Kiểm tra và đóng gói lại vi_VN.zip
```

## Giấy phép

Phát hành theo giấy phép **GNU General Public License v2.0 (GPL-2.0)**, phiên bản 2 hoặc (tùy bạn chọn) bất kỳ phiên bản nào về sau — xem [LICENSE](LICENSE).
