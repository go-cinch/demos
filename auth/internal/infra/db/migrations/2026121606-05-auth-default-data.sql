-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes reference action definitions seeded by 04-action-default-data.sql.
INSERT INTO t_role (name, word) VALUES
    ('Super', 'super');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('super', '{6674V6GB,D6JW7W88,5D95QQAG,JP4KJTBB}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- The initial super password is super.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('super', 'super', '24CV4XB7', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('super', '{TGQABA25,QCFG5VB7}'::TEXT[])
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
    ('guest', '{BJNM8ELQ,TC6Q6RE7}'::TEXT[]),
    ('admin', '{TGQABA25,BJNM8ELQ,7W2Q5PGQ,6TFQVSVF,C74VMTVF,GSTA77TY,7JGW3EP3,NGECP4FP,KNCYLGTB,TPFQMHBP,WBLSR5JB,8QY237Y4,EYT74L3J,CT75BVAV,BSDGLAEN,EAGW4PPP,ETHANYD9,ANPMDTW7,FDH3J9R4,KDQ48WAP,2BVM2CLM,4LYYGTFV,KNMRC6YV,SWB8F5A9,WS25AVC8,87WM5VXT,A6BEHHA4,WS2BQQX2,QAV3QMH7,TC6Q6RE7,FSP3T96P,5M2JLQ2P,7Q3RDD57,RK36NG94,S6YL2SP8,F29BASQ3,RF8MA58N,XX9N57WV,EL83NT7F,47DV2HL2,BAPJEGXJ,4E7KHLGJ,JHW2MXCH,88EDMHQW,A75JGS8F,DV4JF859,LPNHDHMY,PH3DEYB8,NNMYSLLV,GNDLBM4F,PT59PW2X,HBJHXWVD,RC6TBD3Q,YEY3EMSY,X6RWKVDQ,GJVQ5QDQ,22TFHQ2T}'::TEXT[]),
    ('developer', '{TGQABA25,BJNM8ELQ,7W2Q5PGQ,6TFQVSVF,C74VMTVF,GSTA77TY,7JGW3EP3,NGECP4FP,KNCYLGTB,TPFQMHBP,WBLSR5JB,8QY237Y4,EYT74L3J,CT75BVAV,BSDGLAEN,EAGW4PPP,ETHANYD9,ANPMDTW7,7XVT5YAS,7MNHSCCG,FL56S83H,AXE93QYY,FDH3J9R4,KDQ48WAP,2BVM2CLM,4LYYGTFV,KNMRC6YV,SWB8F5A9,WS25AVC8,9B36XJAT,87WM5VXT,A6BEHHA4,WS2BQQX2,QAV3QMH7,TC6Q6RE7,FSP3T96P,5M2JLQ2P,7Q3RDD57,RK36NG94,S6YL2SP8,F29BASQ3,RF8MA58N,XX9N57WV,EL83NT7F,47DV2HL2,BAPJEGXJ,4E7KHLGJ,JHW2MXCH,88EDMHQW,A75JGS8F,DV4JF859,8SHQ3P8N,A3NTRKTJ,YV29GJPP,RK4PGBND,LPNHDHMY,PH3DEYB8,NNMYSLLV,GNDLBM4F,PT59PW2X,HBJHXWVD,RC6TBD3Q,CXN77FQY,YEY3EMSY,X6RWKVDQ,GJVQ5QDQ,22TFHQ2T}'::TEXT[]),
    ('operator', '{TGQABA25,SWB8F5A9,HBJHXWVD}'::TEXT[])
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
    ('readonly', '{BJNM8ELQ,SWB8F5A9,7W2Q5PGQ,7JGW3EP3,WBLSR5JB,BSDGLAEN,7XVT5YAS,FDH3J9R4,4LYYGTFV,KNMRC6YV,87WM5VXT,TC6Q6RE7,FSP3T96P,S6YL2SP8,EL83NT7F,JHW2MXCH,8SHQ3P8N,LPNHDHMY,GNDLBM4F,PT59PW2X,HBJHXWVD,YEY3EMSY}'::TEXT[]),
    ('write', '{BJNM8ELQ,SWB8F5A9,7W2Q5PGQ,6TFQVSVF,C74VMTVF,GSTA77TY,7JGW3EP3,NGECP4FP,KNCYLGTB,TPFQMHBP,WBLSR5JB,8QY237Y4,EYT74L3J,CT75BVAV,BSDGLAEN,EAGW4PPP,ETHANYD9,ANPMDTW7,7XVT5YAS,7MNHSCCG,FL56S83H,AXE93QYY,FDH3J9R4,KDQ48WAP,2BVM2CLM,4LYYGTFV,KNMRC6YV,87WM5VXT,A6BEHHA4,WS2BQQX2,QAV3QMH7,TC6Q6RE7,FSP3T96P,5M2JLQ2P,7Q3RDD57,RK36NG94,S6YL2SP8,F29BASQ3,RF8MA58N,XX9N57WV,EL83NT7F,47DV2HL2,BAPJEGXJ,4E7KHLGJ,JHW2MXCH,88EDMHQW,A75JGS8F,DV4JF859,8SHQ3P8N,A3NTRKTJ,YV29GJPP,RK4PGBND,LPNHDHMY,PH3DEYB8,NNMYSLLV,GNDLBM4F,PT59PW2X,HBJHXWVD,YEY3EMSY,X6RWKVDQ,GJVQ5QDQ,22TFHQ2T}'::TEXT[]),
    ('nodelete', '{BJNM8ELQ,SWB8F5A9,7W2Q5PGQ,6TFQVSVF,C74VMTVF,7JGW3EP3,NGECP4FP,KNCYLGTB,WBLSR5JB,8QY237Y4,EYT74L3J,BSDGLAEN,EAGW4PPP,ETHANYD9,7XVT5YAS,7MNHSCCG,FL56S83H,FDH3J9R4,KDQ48WAP,4LYYGTFV,KNMRC6YV,87WM5VXT,A6BEHHA4,WS2BQQX2,TC6Q6RE7,FSP3T96P,5M2JLQ2P,7Q3RDD57,S6YL2SP8,F29BASQ3,RF8MA58N,EL83NT7F,47DV2HL2,BAPJEGXJ,JHW2MXCH,88EDMHQW,A75JGS8F,8SHQ3P8N,A3NTRKTJ,YV29GJPP,LPNHDHMY,PH3DEYB8,GNDLBM4F,PT59PW2X,HBJHXWVD,YEY3EMSY,X6RWKVDQ,GJVQ5QDQ}'::TEXT[])
) AS v(group_word, codes)
JOIN t_user_group AS g ON g.word = v.group_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY g.id, a.id;

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('guest', 'guest', '2WRM93MM', 1),
    (NULL, 'readonly', 'XXG3VVPV', 1),
    (NULL, 'write', '72J6KNX6', 1),
    (NULL, 'nodelete', 'KX27F4NT', 1),
    ('admin', 'admin', 'W62NVD7A', 1),
    ('developer', 'developer', '4J7ACWSN', 1),
    ('operator', 'operator', '3S5NKL7M', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('guest', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('readonly', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('write', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('nodelete', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('admin', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('developer', '{TGQABA25,QCFG5VB7}'::TEXT[]),
    ('operator', '{TGQABA25,QCFG5VB7}'::TEXT[])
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
