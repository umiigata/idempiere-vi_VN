-- Ô "Rate" của thuế hiện là "Thuế suất" thay vì "Tỷ giá". Chạy lại nhiều lần vẫn an toàn.
-- iDempiere dùng chung chữ "Rate" cho thuế suất và tỷ giá ngoại tệ, nên phải tách riêng 4 ô thuế (bảng C_Tax),
-- nếu không tiến trình Synchronize Terminology sẽ ghi đè lại thành "Tỷ giá". Nhãn tiếng Anh giữ nguyên.
-- Hoàn tác: UPDATE adempiere.AD_Field SET IsCentrallyMaintained='Y' WHERE AD_Field_ID IN (2871,54492,54518,207822); rồi chạy Synchronize Terminology
SET search_path TO adempiere;
BEGIN;
UPDATE AD_Field f
   SET IsCentrallyMaintained='N', Updated=now(), UpdatedBy=100
  FROM AD_Column c JOIN AD_Table t ON t.AD_Table_ID=c.AD_Table_ID
 WHERE f.AD_Column_ID=c.AD_Column_ID AND t.TableName='C_Tax' AND c.ColumnName='Rate'
   AND f.AD_Field_ID IN (2871,54492,54518,207822) AND f.IsCentrallyMaintained='Y';
UPDATE AD_Field_Trl v
   SET Name='Thuế suất', Description='Thuế suất tính theo phần trăm',
       Help='Thuế suất cho biết phần trăm được nhân với giá trị tính thuế để ra tiền thuế. Ví dụ nhập 10 cho thuế 10%.',
       IsTranslated='Y', Updated=now(), UpdatedBy=100
  FROM AD_Field f JOIN AD_Column c ON c.AD_Column_ID=f.AD_Column_ID JOIN AD_Table t ON t.AD_Table_ID=c.AD_Table_ID
 WHERE v.AD_Field_ID=f.AD_Field_ID AND v.AD_Language='vi_VN' AND t.TableName='C_Tax' AND c.ColumnName='Rate'
   AND f.AD_Field_ID IN (2871,54492,54518,207822) AND v.Name<>'Thuế suất';
COMMIT;
