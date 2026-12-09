-- Kích hoạt ngôn ngữ Tiếng Việt (vi_VN) cho iDempiere - PostgreSQL
-- Chạy bằng user adempiere trên DB idempiere, sau đó vào cửa sổ "Language"
-- chạy tiến trình "Language Maintenance" (Add Missing Translations) cho vi_VN.

-- 1) Thêm bản ghi nếu chưa có (seed chuẩn thường đã có vi_VN ở trạng thái không hoạt động)
INSERT INTO AD_Language (AD_Language, AD_Language_ID, AD_Client_ID, AD_Org_ID, IsActive,
       Created, CreatedBy, Updated, UpdatedBy, Name, PrintName, LanguageISO, CountryCode,
       IsBaseLanguage, IsSystemLanguage, IsDecimalPoint, IsLoginLocale, Processing,
       DatePattern, TimePattern, AD_Language_UU)
SELECT 'vi_VN', (SELECT COALESCE(MAX(AD_Language_ID),0)+1 FROM AD_Language), 0, 0, 'Y',
       now(), 100, now(), 100, 'Vietnamese (Vietnam)', 'Tiếng Việt', 'vi', 'VN',
       'N', 'Y', 'N', 'Y', 'N',
       'dd/MM/yyyy', 'HH:mm:ss', generate_uuid()
WHERE NOT EXISTS (SELECT 1 FROM AD_Language WHERE AD_Language='vi_VN');

-- 2) Bật làm ngôn ngữ hệ thống, định dạng Việt Nam (dấu thập phân là dấu phẩy)
UPDATE AD_Language
   SET IsActive='Y', IsSystemLanguage='Y', IsLoginLocale='Y',
       IsDecimalPoint='N', DatePattern='dd/MM/yyyy', TimePattern='HH:mm:ss',
       PrintName='Tiếng Việt', Updated=now(), UpdatedBy=100
 WHERE AD_Language='vi_VN';
