-- Thêm Tỉnh/Thành phố (@R@) vào mẫu địa chỉ Việt Nam. Chạy lại nhiều lần vẫn an toàn.
-- Hoàn tác: DisplaySequence='@C@,  @P@', CaptureSequence='@A1@ @A2@ @A3@ @A4@ @C@,  @P@ @CO@'
UPDATE C_Country
   SET DisplaySequence='@C@, @R@ @P@',
       CaptureSequence='@A1@ @A2@ @A3@ @A4@ @C@, @R@ @P@ @CO@',
       Updated=now(), UpdatedBy=100
 WHERE CountryCode='VN';
