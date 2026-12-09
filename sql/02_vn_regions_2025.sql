-- Nạp danh sách 34 tỉnh, thành phố trực thuộc Trung ương của Việt Nam
-- theo Nghị quyết số 202/2025/QH15 (hiệu lực từ 01/07/2025) cho iDempiere (PostgreSQL).
--
-- Cách chạy:
--   psql -U adempiere -d idempiere -f sql/02_vn_regions_2025.sql
--
-- Script chạy lặp lại an toàn (idempotent): chỉ thêm nếu tỉnh/thành chưa tồn tại
-- trong C_Region theo C_Country_ID của Việt Nam (CountryCode = 'VN').

BEGIN;

-- 1) Bật sử dụng Tỉnh/Thành phố (HasRegion = 'Y') cho Việt Nam
UPDATE C_Country
   SET HasRegion = 'Y',
       RegionName = COALESCE(NULLIF(RegionName, ''), 'Province/City'),
       Updated = now(),
       UpdatedBy = 100
 WHERE CountryCode = 'VN';

UPDATE C_Country_Trl t
   SET RegionName = 'Tỉnh/Thành phố',
       IsTranslated = 'Y',
       Updated = now(),
       UpdatedBy = 100
  FROM C_Country c
 WHERE t.C_Country_ID = c.C_Country_ID
   AND c.CountryCode = 'VN'
   AND t.AD_Language = 'vi_VN';

-- 2) Nạp 34 tỉnh/thành phố vào C_Region (6 TP trực thuộc TW + 28 tỉnh)
DO $$
DECLARE
    v_country_id NUMERIC(10);
    v_next_id    NUMERIC(10);
    rec          RECORD;
BEGIN
    SELECT C_Country_ID INTO v_country_id
      FROM C_Country
     WHERE CountryCode = 'VN'
     LIMIT 1;

    IF v_country_id IS NULL THEN
        RAISE EXCEPTION 'Không tìm thấy quốc gia Việt Nam (CountryCode = ''VN'') trong bảng C_Country';
    END IF;

    SELECT GREATEST(
               COALESCE((SELECT MAX(C_Region_ID) FROM C_Region WHERE C_Region_ID >= 1000000), 1000000),
               COALESCE((SELECT CurrentNext FROM AD_Sequence WHERE Name = 'C_Region' AND AD_Client_ID = 0), 1000000)
           )
      INTO v_next_id;

    FOR rec IN
        SELECT * FROM (VALUES
            -- 6 Thành phố trực thuộc Trung ương
            ('Hà Nội',           'Thành phố Hà Nội',                                                      'Y'),
            ('TP. Hồ Chí Minh',  'Thành phố Hồ Chí Minh (hợp nhất TP.HCM, Bình Dương, Bà Rịa - Vũng Tàu)', 'N'),
            ('Hải Phòng',        'Thành phố Hải Phòng (hợp nhất Hải Dương, Hải Phòng)',                   'N'),
            ('Đà Nẵng',          'Thành phố Đà Nẵng (hợp nhất Quảng Nam, Đà Nẵng)',                       'N'),
            ('Huế',              'Thành phố Huế',                                                         'N'),
            ('Cần Thơ',          'Thành phố Cần Thơ (hợp nhất Cần Thơ, Hậu Giang, Sóc Trăng)',            'N'),
            -- 28 Tỉnh (xếp theo bảng chữ cái)
            ('An Giang',         'Tỉnh An Giang (hợp nhất Kiên Giang, An Giang)',                         'N'),
            ('Bắc Ninh',         'Tỉnh Bắc Ninh (hợp nhất Bắc Giang, Bắc Ninh)',                          'N'),
            ('Cà Mau',           'Tỉnh Cà Mau (hợp nhất Bạc Liêu, Cà Mau)',                               'N'),
            ('Cao Bằng',         'Tỉnh Cao Bằng',                                                         'N'),
            ('Đắk Lắk',          'Tỉnh Đắk Lắk (hợp nhất Phú Yên, Đắk Lắk)',                              'N'),
            ('Điện Biên',        'Tỉnh Điện Biên',                                                        'N'),
            ('Đồng Nai',         'Tỉnh Đồng Nai (hợp nhất Bình Phước, Đồng Nai)',                         'N'),
            ('Đồng Tháp',        'Tỉnh Đồng Tháp (hợp nhất Tiền Giang, Đồng Tháp)',                       'N'),
            ('Gia Lai',          'Tỉnh Gia Lai (hợp nhất Bình Định, Gia Lai)',                            'N'),
            ('Hà Tĩnh',          'Tỉnh Hà Tĩnh',                                                          'N'),
            ('Hưng Yên',         'Tỉnh Hưng Yên (hợp nhất Thái Bình, Hưng Yên)',                          'N'),
            ('Khánh Hòa',        'Tỉnh Khánh Hòa (hợp nhất Ninh Thuận, Khánh Hòa)',                       'N'),
            ('Lai Châu',         'Tỉnh Lai Châu',                                                         'N'),
            ('Lâm Đồng',         'Tỉnh Lâm Đồng (hợp nhất Đắk Nông, Bình Thuận, Lâm Đồng)',               'N'),
            ('Lạng Sơn',         'Tỉnh Lạng Sơn',                                                         'N'),
            ('Lào Cai',          'Tỉnh Lào Cai (hợp nhất Lào Cai, Yên Bái)',                              'N'),
            ('Nghệ An',          'Tỉnh Nghệ An',                                                          'N'),
            ('Ninh Bình',        'Tỉnh Ninh Bình (hợp nhất Hà Nam, Nam Định, Ninh Bình)',                 'N'),
            ('Phú Thọ',          'Tỉnh Phú Thọ (hợp nhất Vĩnh Phúc, Hòa Bình, Phú Thọ)',                  'N'),
            ('Quảng Ngãi',       'Tỉnh Quảng Ngãi (hợp nhất Kon Tum, Quảng Ngãi)',                        'N'),
            ('Quảng Ninh',       'Tỉnh Quảng Ninh',                                                       'N'),
            ('Quảng Trị',        'Tỉnh Quảng Trị (hợp nhất Quảng Bình, Quảng Trị)',                       'N'),
            ('Sơn La',           'Tỉnh Sơn La',                                                           'N'),
            ('Tây Ninh',         'Tỉnh Tây Ninh (hợp nhất Long An, Tây Ninh)',                            'N'),
            ('Thái Nguyên',      'Tỉnh Thái Nguyên (hợp nhất Bắc Kạn, Thái Nguyên)',                      'N'),
            ('Thanh Hóa',        'Tỉnh Thanh Hóa',                                                        'N'),
            ('Tuyên Quang',      'Tỉnh Tuyên Quang (hợp nhất Hà Giang, Tuyên Quang)',                     'N'),
            ('Vĩnh Long',        'Tỉnh Vĩnh Long (hợp nhất Bến Tre, Trà Vinh, Vĩnh Long)',                'N')
        ) AS t(name, description, is_default)
    LOOP
        IF NOT EXISTS (
            SELECT 1 FROM C_Region
             WHERE C_Country_ID = v_country_id
               AND Name = rec.name
        ) THEN
            v_next_id := v_next_id + 1;
            INSERT INTO C_Region (
                C_Region_ID, AD_Client_ID, AD_Org_ID, IsActive,
                Created, CreatedBy, Updated, UpdatedBy,
                Name, Description, C_Country_ID, IsDefault, C_Region_UU
            ) VALUES (
                v_next_id, 0, 0, 'Y',
                now(), 100, now(), 100,
                rec.name, rec.description, v_country_id, rec.is_default, generate_uuid()
            );
        END IF;
    END LOOP;

    -- 3) Đồng bộ lại AD_Sequence của C_Region
    UPDATE AD_Sequence
       SET CurrentNext = GREATEST(CurrentNext, v_next_id + 1),
           Updated = now(),
           UpdatedBy = 100
     WHERE Name = 'C_Region'
       AND AD_Client_ID = 0;

    -- 4) Thêm bản dịch vi_VN trong C_Region_Trl (nếu ngôn ngữ vi_VN đã được kích hoạt)
    INSERT INTO C_Region_Trl (
        C_Region_ID, AD_Language, AD_Client_ID, AD_Org_ID, IsActive,
        Created, CreatedBy, Updated, UpdatedBy,
        Name, IsTranslated, C_Region_Trl_UU
    )
    SELECT r.C_Region_ID, 'vi_VN', 0, 0, 'Y',
           now(), 100, now(), 100,
           r.Name, 'Y', generate_uuid()
      FROM C_Region r
     WHERE r.C_Country_ID = v_country_id
       AND EXISTS (SELECT 1 FROM AD_Language WHERE AD_Language = 'vi_VN' AND IsActive = 'Y')
       AND NOT EXISTS (
           SELECT 1 FROM C_Region_Trl tr
            WHERE tr.C_Region_ID = r.C_Region_ID
              AND tr.AD_Language = 'vi_VN'
       );
END $$;

COMMIT;
