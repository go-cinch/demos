-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes reference action definitions seeded by 04-action-default-data.sql.
INSERT INTO t_role (name, word) VALUES
    ('Super', 'super');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('super', '{HWGY75KR,9E3GL75V,24W8FF3F,PB8Q6Y25}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- The initial super password is super.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('super', 'super', '5RRD7K6D', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('super', '{5JWAEXSW,H59LLBJ5}'::TEXT[])
) AS v(username, codes)
JOIN t_user AS u ON u.username = v.username
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY u.id, a.id;

INSERT INTO t_user_security (user_id, password_hash)
SELECT u.id, v.password_hash
FROM (VALUES
    ('super', '$2a$10$Wx41MADqB3kuLD/bdD8DIeph55Oeo9HABKGt2p2ilqdkHAfZ7EGPm')
) AS v(username, password_hash)
JOIN t_user AS u ON u.username = v.username;

-- Additional example identities are included only when only_super=false.
INSERT INTO t_role (name, word) VALUES
    ('Guest', 'guest'),
    ('Admin', 'admin'),
    ('Developer', 'developer'),
    ('Operator', 'operator');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('guest', '{MSLJCEY5,SPJFGMME}'::TEXT[]),
    ('admin', '{5JWAEXSW,MSLJCEY5,7BYPPLLB,L4EXJA2J,QFPCVJA2,CNVJHXLR,XSE4954A,E599ASRP,LYDK84P4,55CJHF4C,6XDSH6V6,D53N2SKL,CE7769X4,YEDCR2MS,Y6PW5GDA,XLXJEQVV,3MWED4JQ,HQKJGGA3,BAE4SYQ3,4T46DWNH,BFL82LRT,HXKAQJ2A,R6EREERR,BCATD3RE,EQLAPVRK,GEPKG24G,8CFCRQB2,BELKD75N,WT6BWBC6,SPJFGMME,PE43YXLC,84298SWT,TMX4TH75,WQ4MY3F4,7R686WHX,3QC63E9N,GPF86YDN,BCGBDNG2,HP45JGT4,HHMTACEF,BCFGQW44,36APHC95,L2HSCQKT,JEJGCJKD,RSLGYG3J,FGHFCNLP,SN5DACFL,2EGJN25Q,TES5Y8NF,PFSJN8JM,GBEHKRJ7,5HVAQWAC,JM599GAV,L7BPPSFD,2BBQEH6K,L2SDM22A,9LD2WSBE}'::TEXT[]),
    ('developer', '{5JWAEXSW,MSLJCEY5,7BYPPLLB,L4EXJA2J,QFPCVJA2,CNVJHXLR,XSE4954A,E599ASRP,LYDK84P4,55CJHF4C,6XDSH6V6,D53N2SKL,CE7769X4,YEDCR2MS,Y6PW5GDA,XLXJEQVV,3MWED4JQ,HQKJGGA3,J5LEF85M,EJ26554P,3NN9TH2E,TQ7N44TA,BAE4SYQ3,4T46DWNH,BFL82LRT,HXKAQJ2A,R6EREERR,BCATD3RE,EQLAPVRK,676WXB7Y,GEPKG24G,8CFCRQB2,BELKD75N,WT6BWBC6,SPJFGMME,PE43YXLC,84298SWT,TMX4TH75,WQ4MY3F4,7R686WHX,3QC63E9N,GPF86YDN,BCGBDNG2,HP45JGT4,HHMTACEF,BCFGQW44,36APHC95,L2HSCQKT,JEJGCJKD,RSLGYG3J,FGHFCNLP,R8KDQQB8,DPPK7JBT,3NLCEMVG,5DG9YMFG,SN5DACFL,2EGJN25Q,TES5Y8NF,PFSJN8JM,GBEHKRJ7,5HVAQWAC,JM599GAV,74D8SR33,L7BPPSFD,2BBQEH6K,L2SDM22A,9LD2WSBE}'::TEXT[]),
    ('operator', '{5JWAEXSW,BCATD3RE,5HVAQWAC}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- Demo groups cover all ordinary admin pages, including workspace, dictionaries,
-- message management and both audit pages. Developer/catalog publishing remains
-- a separate capability of the Developer role, never implied by a demo tier.
-- Read Only: read. Read Write: read/create/update/delete. No Delete: read/create/update.
-- Personal account, inbox and session defaults remain assigned directly below.
INSERT INTO t_user_group (name, word) VALUES
    ('Read Only', 'readonly'),
    ('Read Write', 'write'),
    ('No Delete', 'nodelete');

INSERT INTO t_user_group_action_relation (user_group_id, action_id)
SELECT g.id, a.id
FROM (VALUES
    ('readonly', '{MSLJCEY5,BCATD3RE,7BYPPLLB,XSE4954A,6XDSH6V6,Y6PW5GDA,J5LEF85M,BAE4SYQ3,HXKAQJ2A,R6EREERR,GEPKG24G,SPJFGMME,PE43YXLC,7R686WHX,HP45JGT4,L2HSCQKT,R8KDQQB8,SN5DACFL,PFSJN8JM,GBEHKRJ7,5HVAQWAC,L7BPPSFD}'::TEXT[]),
    ('write', '{MSLJCEY5,BCATD3RE,7BYPPLLB,L4EXJA2J,QFPCVJA2,CNVJHXLR,XSE4954A,E599ASRP,LYDK84P4,55CJHF4C,6XDSH6V6,D53N2SKL,CE7769X4,YEDCR2MS,Y6PW5GDA,XLXJEQVV,3MWED4JQ,HQKJGGA3,J5LEF85M,EJ26554P,3NN9TH2E,TQ7N44TA,BAE4SYQ3,4T46DWNH,BFL82LRT,HXKAQJ2A,R6EREERR,GEPKG24G,8CFCRQB2,BELKD75N,WT6BWBC6,SPJFGMME,PE43YXLC,84298SWT,TMX4TH75,WQ4MY3F4,7R686WHX,3QC63E9N,GPF86YDN,BCGBDNG2,HP45JGT4,HHMTACEF,BCFGQW44,36APHC95,L2HSCQKT,JEJGCJKD,RSLGYG3J,FGHFCNLP,R8KDQQB8,DPPK7JBT,3NLCEMVG,5DG9YMFG,SN5DACFL,2EGJN25Q,TES5Y8NF,PFSJN8JM,GBEHKRJ7,5HVAQWAC,L7BPPSFD,2BBQEH6K,L2SDM22A,9LD2WSBE}'::TEXT[]),
    ('nodelete', '{MSLJCEY5,BCATD3RE,7BYPPLLB,L4EXJA2J,QFPCVJA2,XSE4954A,E599ASRP,LYDK84P4,6XDSH6V6,D53N2SKL,CE7769X4,Y6PW5GDA,XLXJEQVV,3MWED4JQ,J5LEF85M,EJ26554P,3NN9TH2E,BAE4SYQ3,4T46DWNH,HXKAQJ2A,R6EREERR,GEPKG24G,8CFCRQB2,BELKD75N,SPJFGMME,PE43YXLC,84298SWT,TMX4TH75,7R686WHX,3QC63E9N,GPF86YDN,HP45JGT4,HHMTACEF,BCFGQW44,L2HSCQKT,JEJGCJKD,RSLGYG3J,R8KDQQB8,DPPK7JBT,3NLCEMVG,SN5DACFL,2EGJN25Q,PFSJN8JM,GBEHKRJ7,5HVAQWAC,L7BPPSFD,2BBQEH6K,L2SDM22A}'::TEXT[])
) AS v(group_word, codes)
JOIN t_user_group AS g ON g.word = v.group_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY g.id, a.id;

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('guest', 'guest', '76BWRLJW', 1),
    (NULL, 'readonly', 'QRWK8FAM', 1),
    (NULL, 'write', 'BMSTKTGJ', 1),
    (NULL, 'nodelete', '7JVTWHBT', 1),
    ('admin', 'admin', 'RGW3HGNY', 1),
    ('developer', 'developer', 'H99BGGJX', 1),
    ('operator', 'operator', '36KQ9RA6', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('guest', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('readonly', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('write', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('nodelete', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('admin', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('developer', '{5JWAEXSW,H59LLBJ5}'::TEXT[]),
    ('operator', '{5JWAEXSW,H59LLBJ5}'::TEXT[])
) AS v(username, codes)
JOIN t_user AS u ON u.username = v.username
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY u.id, a.id;

INSERT INTO t_user_security (user_id, password_hash)
SELECT u.id, v.password_hash
FROM (VALUES
    ('guest', '$2a$10$DzWbkb12WHoyj5UPIAdHBOYXFi6jn5gzQRUoOU8c6oZ9XJx9w6Tju'),
    ('readonly', '$2a$10$e5bhTbZUo8JLBWOfxWY7A.BpiGCTgvV3PxIhPozM9UolwFuENjIZi'),
    ('write', '$2a$10$SB4cqKKE5t9ACvMXtHaJuOafN1nvJgdK.5XxVAITBCSsU.gSNTbAm'),
    ('nodelete', '$2a$10$.QZNNNrOuEdPvV0UdYwEae942Bb7Hr28Zb0vrbBRocHUkSpqk/Uqu'),
    ('admin', '$2a$10$30p0/2rXDEQMlENvObbsOOWEcQ/UtK7HwTnSph0OWg9YSXWWWADjm'),
    ('developer', '$2a$10$27TEL7BVoUIC1eBQaOsIueLPuoID2VA.2aIXAy4kcI5e3IaxwDIl.'),
    ('operator', '$2a$10$ibw1wSobR/4DJhrPPey6.ekHt/1XuPwzf16D.MUpWQQHHz9k/yGJe')
) AS v(username, password_hash)
JOIN t_user AS u ON u.username = v.username;

INSERT INTO t_user_user_group_relation (user_id, user_group_id)
SELECT u.id, g.id
FROM (VALUES
    ('readonly', 'readonly'),
    ('write', 'write'),
    ('nodelete', 'nodelete')
) AS v(username, group_word)
JOIN t_user AS u ON u.username = v.username
JOIN t_user_group AS g ON g.word = v.group_word;

-- A fresh schema has no messages; initialize zero-count statistics and broadcast version anchor.
INSERT INTO t_msg_broadcast_state (id, version) VALUES (1, 0);

INSERT INTO t_user_msg_status (user_id)
SELECT id
FROM t_user
ORDER BY id;

-- +migrate Down
-- Undo only the tables seeded above. DELETE avoids requiring every table
-- referencing t_user to participate in a TRUNCATE.
DELETE FROM t_user_msg_status;

DELETE FROM t_msg_broadcast_state;

DELETE FROM t_user_action_relation;

DELETE FROM t_user_group_action_relation;

DELETE FROM t_user_user_group_relation;

DELETE FROM t_role_action_relation;

DELETE FROM t_user_security;

DELETE FROM t_user;

DELETE FROM t_user_group;

DELETE FROM t_role;

SELECT setval(pg_get_serial_sequence('t_user_group', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_user', 'id'), 1, FALSE);
SELECT setval(pg_get_serial_sequence('t_role', 'id'), 1, FALSE);
