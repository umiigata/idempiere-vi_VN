# Bảng thuật ngữ iDempiere EN → VI (bắt buộc dùng thống nhất)

## Nguyên tắc chung
- Văn phong: tiếng Việt chuẩn mực, ngắn gọn, đúng thuật ngữ kế toán/ERP Việt Nam (theo Thông tư 200/133). Dùng "bạn" khi cần xưng hô với người dùng; tránh dịch word-by-word.
- Nhãn (Name, PrintName, menu, tab, cửa sổ, nút): ngắn, viết hoa chữ cái đầu câu (VD: "Đơn bán hàng", không phải "Đơn Bán Hàng").
- GIỮ NGUYÊN tuyệt đối: placeholder `{0}`, `{1}`, `{0,number,#}`, `%s`, `@Biến@`, `@#AD_Client_ID@`, `${...}`, thẻ HTML (`<b>`, `<br>`, `<a href=...>`), ký tự `\n`, entity `&amp;`, tên bảng/cột kỹ thuật (C_Order, AD_Client_ID, M_Product_ID, DocStatus...), SQL, URL, đường dẫn, tên lớp Java, mã/viết tắt chuẩn (ID, UOM, BOM, MRP, CRM, SKU, UPC/EAN, ISO, VAT, EDI, LDAP, SMTP, URL, HTML, PDF, XML, CSV, OK, IBAN, SWIFT, GL...). Có thể giữ viết tắt rồi chú thích nếu cần.
- Giữ khoảng trắng đầu/cuối chuỗi và dấu câu kết thúc (":", "...", "?") như bản gốc.
- Ký tự `&` đứng trước một chữ cái trong nhãn nút (mnemonic, VD "&OK") → giữ `&` ở đầu từ tương ứng.
- Các mục như "zero", "one" (AD_Message số đếm) dịch là "không", "một"...
- Tên quốc gia/vùng/tiền tệ: dùng tên tiếng Việt thông dụng (Germany → Đức, United States → Hoa Kỳ, Euro → Euro, US Dollar → Đô la Mỹ). Tên bang/tỉnh nước ngoài giữ nguyên nếu không có tên Việt phổ biến.
- Độ dài: nếu mục có `max`, bản dịch KHÔNG được vượt quá số ký tự đó (đặc biệt Name/PrintName ≤ 60).

## Thuật ngữ cốt lõi
| English | Tiếng Việt |
|---|---|
| Client | Doanh nghiệp (Tenant) → dùng "Doanh nghiệp" |
| Tenant | Doanh nghiệp |
| Organization | Đơn vị |
| Business Partner (BP) | Đối tác |
| Business Partner Group | Nhóm đối tác |
| Customer | Khách hàng |
| Vendor | Nhà cung cấp |
| Employee | Nhân viên |
| Sales Representative | Nhân viên kinh doanh |
| User / Contact | Người dùng / Người liên hệ |
| Role | Vai trò |
| Window / Tab / Field | Cửa sổ / Thẻ / Trường |
| Process | Tiến trình |
| Report | Báo cáo |
| Form | Biểu mẫu |
| Workflow | Quy trình (workflow) → "Quy trình" |
| Menu | Menu |
| Record | Bản ghi |
| Document | Chứng từ |
| Document No | Số chứng từ |
| Document Type | Loại chứng từ |
| Document Status | Trạng thái chứng từ |
| Document Action | Hành động chứng từ |
| Draft / In Progress / Completed / Closed / Voided / Reversed / Approved / Not Approved / Invalid | Nháp / Đang xử lý / Hoàn tất / Đã đóng / Đã hủy / Đã đảo / Đã duyệt / Không duyệt / Không hợp lệ |
| Complete / Void / Reverse - Correct / Reverse - Accrual / Re-activate / Prepare / Post | Hoàn tất / Hủy / Đảo - Sửa / Đảo - Dồn tích / Mở lại / Chuẩn bị / Ghi sổ |
| Posted | Đã ghi sổ |
| Processed | Đã xử lý |
| Active | Hoạt động |
| Sales Order | Đơn bán hàng |
| Purchase Order | Đơn mua hàng |
| Requisition | Yêu cầu mua hàng |
| Quotation / Proposal | Báo giá |
| Invoice (Customer) / AR Invoice | Hóa đơn bán hàng |
| Invoice (Vendor) / AP Invoice | Hóa đơn mua hàng |
| Credit Memo | Giấy báo có / Hóa đơn điều chỉnh giảm → "Giấy báo có" |
| Debit Memo | Giấy báo nợ |
| Shipment (Customer) | Phiếu xuất kho giao hàng |
| Material Receipt | Phiếu nhập kho |
| Receipt (payment) | Phiếu thu |
| Payment | Thanh toán / Phiếu chi (tùy ngữ cảnh) |
| Allocation | Phân bổ (đối trừ công nợ) |
| Payment Term | Điều khoản thanh toán |
| Payment Rule | Phương thức thanh toán |
| Bank Statement | Sổ phụ ngân hàng |
| Bank Account | Tài khoản ngân hàng |
| Cash Journal / Cash Book | Sổ quỹ tiền mặt |
| Charge | Chi phí khác (Charge) → "Chi phí" |
| Price List / Price List Version | Bảng giá / Phiên bản bảng giá |
| List Price / Standard Price / Limit Price | Giá niêm yết / Giá chuẩn / Giá sàn |
| Discount Schema | Lược đồ chiết khấu |
| Discount | Chiết khấu |
| Tax / Tax Category / Tax Rate | Thuế / Nhóm thuế / Thuế suất |
| Currency / Conversion Rate | Tiền tệ / Tỷ giá |
| Amount / Qty / Quantity | Số tiền / SL / Số lượng |
| Grand Total / Total Lines | Tổng cộng / Tổng tiền hàng |
| Line / Line No | Dòng / Số dòng |
| Product | Sản phẩm |
| Product Category | Nhóm sản phẩm |
| Unit of Measure (UOM) | Đơn vị tính (ĐVT) |
| Warehouse / Locator | Kho / Vị trí kho |
| Inventory / Physical Inventory | Tồn kho / Kiểm kê |
| Inventory Move | Chuyển kho |
| Internal Use | Xuất dùng nội bộ |
| On Hand Qty / Reserved / Ordered | SL tồn / Đã giữ chỗ / Đã đặt |
| Attribute Set Instance (ASI) | Bộ thuộc tính cụ thể |
| Lot / Serial No | Lô / Số sê-ri |
| Guarantee Date | Hạn bảo hành / Hạn dùng |
| Bill of Materials (BOM) | Định mức nguyên vật liệu (BOM) |
| Manufacturing / Production | Sản xuất |
| Resource | Nguồn lực |
| Project / Phase / Task | Dự án / Giai đoạn / Công việc |
| Campaign / Activity | Chiến dịch / Hoạt động |
| Request | Yêu cầu |
| Asset | Tài sản |
| Depreciation | Khấu hao |
| Accounting / Accounting Schema | Kế toán / Lược đồ kế toán |
| Account / Account Element | Tài khoản / Thành phần tài khoản |
| Chart of Accounts | Hệ thống tài khoản |
| General Ledger (GL) / GL Journal | Sổ cái / Bút toán tổng hợp |
| Journal / Batch | Bút toán / Lô bút toán |
| Fact / Accounting Fact | Bút toán kế toán |
| Debit / Credit | Nợ / Có |
| Accounting Date / Transaction Date | Ngày hạch toán / Ngày giao dịch |
| Period / Calendar / Year | Kỳ / Lịch / Năm |
| Open / Closed Period | Kỳ mở / Kỳ đã đóng |
| Budget | Ngân sách |
| Cost / Costing Method | Giá vốn, chi phí / Phương pháp tính giá |
| Average PO / Average Invoice / FIFO / LIFO / Standard Costing | Bình quân theo PO / Bình quân theo hóa đơn / FIFO / LIFO / Giá thành định mức |
| Receivable / Payable | Phải thu / Phải trả |
| Revenue / Expense | Doanh thu / Chi phí |
| Commission | Hoa hồng |
| Dunning | Nhắc nợ |
| Withholding | Khấu trừ tại nguồn |
| Location / Address | Địa điểm / Địa chỉ |
| Region / City / Postal | Tỉnh/Bang / Thành phố / Mã bưu chính |
| Phone / Fax / EMail | Điện thoại / Fax / Email |
| Description / Comment / Help / Note | Mô tả / Ghi chú / Trợ giúp / Ghi chú |
| Search Key | Mã |
| Name | Tên |
| Default | Mặc định |
| Valid from / Valid to | Hiệu lực từ / Hiệu lực đến |
| Created / Created By / Updated / Updated By | Ngày tạo / Người tạo / Ngày cập nhật / Người cập nhật |
| Sequence | Thứ tự / Dãy số (sequence của số chứng từ) |
| Reference | Tham chiếu |
| Element | Phần tử |
| Column / Table | Cột / Bảng |
| System / System Admin | Hệ thống / Quản trị hệ thống |
| Application Dictionary | Từ điển ứng dụng |
| Translation | Bản dịch |
| Print Format | Mẫu in |
| Info Window | Cửa sổ tra cứu |
| Dashboard | Bảng điều khiển |
| Attachment | Tệp đính kèm |
| Archive | Lưu trữ |
| Zoom | Mở chi tiết |
| Query / Search / Lookup | Truy vấn / Tìm kiếm / Tra cứu |
| Save / Delete / Cancel / Refresh / New / Copy | Lưu / Xóa / Hủy / Làm mới / Thêm mới / Sao chép |
| Yes / No | Có / Không |
| Error / Warning / Info | Lỗi / Cảnh báo / Thông tin |
| Login / Logout / Password | Đăng nhập / Đăng xuất / Mật khẩu |
| Preference | Tùy chọn |
| Cache Reset | Xóa bộ nhớ đệm |
| Notice | Thông báo |
| Mandatory | Bắt buộc |
| Read Only | Chỉ đọc |
| Approval / Approve | Phê duyệt / Duyệt |
| Freight | Phí vận chuyển |
| Shipper | Đơn vị vận chuyển |
| Delivery Rule / Delivery Via | Quy tắc giao hàng / Hình thức giao hàng |
| Invoice Rule | Quy tắc lập hóa đơn |
| Drop Ship | Giao thẳng |
| RMA (Return Material Authorization) | Phiếu trả hàng (RMA) |
| POS | Bán hàng tại quầy (POS) |
| Counter Document | Chứng từ đối ứng |
| Intercompany / Inter-org | Liên công ty / Liên đơn vị |
| Matching (Match PO / Match Invoice) | Đối chiếu (Đối chiếu PO / Đối chiếu hóa đơn) |
| Landed Cost | Chi phí mua hàng (Landed cost) |
| Replenish | Bổ sung hàng |
| Distribution Order | Lệnh điều chuyển |
| Manufacturing Order | Lệnh sản xuất |
