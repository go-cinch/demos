-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes are resolved by the following action seed migration before startup completes.
INSERT INTO t_role (id, name, word, action) VALUES
    (1, 'Super', 'super', '534CAWWG,66KRFQRV');

-- The initial super password is super.
INSERT INTO t_user (id, role_id, username, code, password, status, action) VALUES
    (1, 1, 'super', 'G2TEVQAQ', '$2a$10$Wx41MADqB3kuLD/bdD8DIeph55Oeo9HABKGt2p2ilqdkHAfZ7EGPm', 1, 'ACPAKH96,GTL4BXWS');

-- Additional example identities are included only when only_super=false.
INSERT INTO t_role (id, name, word, action) VALUES
    (2, 'Guest', 'guest', 'XA336R88,MG5LB66T'),
    (3, 'Admin', 'admin', 'ACPAKH96,XA336R88,XH67J5SG,5LY9M394,N4BF42HR,HYVRA43L,KDMJQ6GW,QGNEGXQF,TQQNN83X,DQ52JRB8,2XX7YAGK,BEC2Q298,DC3GFTL8,QPCKJF97,RC8LA4FB,KS94XDEE,6ADTTNBH,KT8GXT4E,RBQ4KK2R,AY4HSJWQ,2LQ29KYC,L7M87GPT,WFPD3XYJ,SN2DFRFN,HXKYBM3D,MG5LB66T,T7NKNXHC,3D25MPSR,V3WBYC3D,Q89YACST,9W364S53,2CX3A4C7,JA2SKQQV,SHXK75VF,QQ9GTNKL,HFRDC8TD,D34YMGJ9,MV6Y68K5,FRRENDAK,Q35B5YRY,TLGWL8TQ,VWGCPPVN,JJPAP6SM,R5KATK76,JBCGDX2G,6B7SPVHW,5CSAEFR2,37N6BMYG,K7MAFF52'),
    (4, 'Developer', 'developer', 'ACPAKH96,XA336R88,XH67J5SG,5LY9M394,N4BF42HR,HYVRA43L,KDMJQ6GW,QGNEGXQF,TQQNN83X,DQ52JRB8,2XX7YAGK,BEC2Q298,DC3GFTL8,QPCKJF97,RC8LA4FB,KS94XDEE,6ADTTNBH,KT8GXT4E,5GWBVX2E,4CC3J8AN,JMY2G8M3,L99SHM75,RBQ4KK2R,AY4HSJWQ,2LQ29KYC,L7M87GPT,WFPD3XYJ,SN2DFRFN,HXKYBM3D,VJ276NAY,MG5LB66T,T7NKNXHC,3D25MPSR,V3WBYC3D,Q89YACST,9W364S53,2CX3A4C7,JA2SKQQV,SHXK75VF,QQ9GTNKL,HFRDC8TD,D34YMGJ9,MV6Y68K5,FRRENDAK,Q35B5YRY,TLGWL8TQ,VWGCPPVN,FW92H49H,ACFSTS7M,LR5A68AF,XGX3PKTQ,JJPAP6SM,R5KATK76,JBCGDX2G,6B7SPVHW,5CSAEFR2,37N6BMYG,K7MAFF52,BPQ46RVK'),
    (5, 'Operator', 'operator', 'ACPAKH96,SN2DFRFN,37N6BMYG');

-- Demo groups cover all ordinary admin pages, including workspace, dictionaries,
-- message management and both audit pages. Developer/catalog publishing remains
-- a separate capability of the Developer role, never implied by a demo tier.
-- Read Only: read. Read Write: read/create/update/delete. No Delete: read/create/update.
-- Personal account, inbox and session defaults remain assigned directly below.
INSERT INTO t_user_group (id, name, word, action) VALUES
    (1, 'Read Only', 'readonly', 'XA336R88,SN2DFRFN,XH67J5SG,KDMJQ6GW,2XX7YAGK,RC8LA4FB,5GWBVX2E,RBQ4KK2R,L7M87GPT,WFPD3XYJ,MG5LB66T,T7NKNXHC,9W364S53,QQ9GTNKL,FRRENDAK,FW92H49H,JJPAP6SM,6B7SPVHW,5CSAEFR2,37N6BMYG'),
    (2, 'Read Write', 'write', 'XA336R88,SN2DFRFN,XH67J5SG,5LY9M394,N4BF42HR,HYVRA43L,KDMJQ6GW,QGNEGXQF,TQQNN83X,DQ52JRB8,2XX7YAGK,BEC2Q298,DC3GFTL8,QPCKJF97,RC8LA4FB,KS94XDEE,6ADTTNBH,KT8GXT4E,5GWBVX2E,4CC3J8AN,JMY2G8M3,L99SHM75,RBQ4KK2R,AY4HSJWQ,2LQ29KYC,L7M87GPT,WFPD3XYJ,MG5LB66T,T7NKNXHC,3D25MPSR,V3WBYC3D,Q89YACST,9W364S53,2CX3A4C7,JA2SKQQV,SHXK75VF,QQ9GTNKL,HFRDC8TD,D34YMGJ9,MV6Y68K5,FRRENDAK,Q35B5YRY,TLGWL8TQ,VWGCPPVN,FW92H49H,ACFSTS7M,LR5A68AF,XGX3PKTQ,JJPAP6SM,R5KATK76,JBCGDX2G,6B7SPVHW,5CSAEFR2,37N6BMYG'),
    (3, 'No Delete', 'nodelete', 'XA336R88,SN2DFRFN,XH67J5SG,5LY9M394,N4BF42HR,KDMJQ6GW,QGNEGXQF,TQQNN83X,2XX7YAGK,BEC2Q298,DC3GFTL8,RC8LA4FB,KS94XDEE,6ADTTNBH,5GWBVX2E,4CC3J8AN,JMY2G8M3,RBQ4KK2R,AY4HSJWQ,L7M87GPT,WFPD3XYJ,MG5LB66T,T7NKNXHC,3D25MPSR,V3WBYC3D,9W364S53,2CX3A4C7,JA2SKQQV,QQ9GTNKL,HFRDC8TD,D34YMGJ9,FRRENDAK,Q35B5YRY,TLGWL8TQ,FW92H49H,ACFSTS7M,LR5A68AF,JJPAP6SM,R5KATK76,6B7SPVHW,5CSAEFR2,37N6BMYG');

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (id, role_id, username, code, password, status, action) VALUES
    (2, 2, 'guest', '2HL6D56Y', '$2a$10$DzWbkb12WHoyj5UPIAdHBOYXFi6jn5gzQRUoOU8c6oZ9XJx9w6Tju', 1, 'ACPAKH96,GTL4BXWS'),
    (3, NULL, 'readonly', '2T4DSXVY', '$2a$10$e5bhTbZUo8JLBWOfxWY7A.BpiGCTgvV3PxIhPozM9UolwFuENjIZi', 1, 'ACPAKH96,GTL4BXWS'),
    (4, NULL, 'write', '3YTDGQFX', '$2a$10$SB4cqKKE5t9ACvMXtHaJuOafN1nvJgdK.5XxVAITBCSsU.gSNTbAm', 1, 'ACPAKH96,GTL4BXWS'),
    (5, NULL, 'nodelete', 'KPXPHDTX', '$2a$10$.QZNNNrOuEdPvV0UdYwEae942Bb7Hr28Zb0vrbBRocHUkSpqk/Uqu', 1, 'ACPAKH96,GTL4BXWS'),
    (6, 3, 'admin', '4DVBMW6K', '$2a$10$30p0/2rXDEQMlENvObbsOOWEcQ/UtK7HwTnSph0OWg9YSXWWWADjm', 1, 'ACPAKH96,GTL4BXWS'),
    (7, 4, 'developer', '7GTQ6AJR', '$2a$10$27TEL7BVoUIC1eBQaOsIueLPuoID2VA.2aIXAy4kcI5e3IaxwDIl.', 1, 'ACPAKH96,GTL4BXWS'),
    (8, 5, 'operator', 'VCEVCKDV', '$2a$10$ibw1wSobR/4DJhrPPey6.ekHt/1XuPwzf16D.MUpWQQHHz9k/yGJe', 1, 'ACPAKH96,GTL4BXWS');

INSERT INTO t_user_user_group_relation (user_id, user_group_id) VALUES
    (3, 1),
    (4, 2),
    (5, 3);

-- A fresh schema has no messages; initialize zero-count statistics for seed users.
INSERT INTO t_user_msg_status (user_id)
SELECT id
FROM t_user
ORDER BY id;

SELECT setval(pg_get_serial_sequence('t_role', 'id'), (SELECT MAX(id) FROM t_role), TRUE);
SELECT setval(pg_get_serial_sequence('t_user_group', 'id'), (SELECT MAX(id) FROM t_user_group), TRUE);
SELECT setval(pg_get_serial_sequence('t_user', 'id'), (SELECT MAX(id) FROM t_user), TRUE);

-- +migrate Down
-- Undo only the tables seeded above. DELETE avoids requiring every table
-- referencing t_user to participate in a TRUNCATE.
DELETE FROM t_user_msg_status;

DELETE FROM t_user_user_group_relation;

DELETE FROM t_user;

DELETE FROM t_user_group;

DELETE FROM t_role;

SELECT setval(pg_get_serial_sequence('t_user_msg_status', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_user_user_group_relation', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_user_group', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_user', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_role', 'id'), 1, FALSE);
