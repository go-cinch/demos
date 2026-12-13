-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes reference action definitions seeded by 04-action-default-data.sql.
INSERT INTO t_role (name, word) VALUES
    ('Super', 'super');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('super', '{WFWWH4DM,YXPW7BCF,JKY29HF7,D3VF7PCH}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- The initial super password is super.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('super', 'super', 'N3SR7PL3', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('super', '{7KHWMHVG,KC7YYQJY}'::TEXT[])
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
    ('guest', '{9A5454HE,LTWRJ4E5}'::TEXT[]),
    ('admin', '{7KHWMHVG,9A5454HE,GD9XFGCP,KW9GX252,LHW6KYA6,QFEQG3PN,X5WP95JX,GEXHJ7EC,4QVXAMPN,TS7HXQKK,FLC6KY6F,5MP8XVS7,RMJYW4GM,2BQKK4SW,9MGY64T5,J2QLADPR,3CNQ3Y2Y,P99KQPTA,PC6M86FH,H48RSQ4Y,2G49XBMN,XWQSLQQV,GXHKLLB7,VWRRBQFM,ENYLHH5S,JNNYR2SM,DH7KTQX3,7H9J9FC4,AKCNTLMR,LTWRJ4E5,T9SB8P3E,NMLHBH8B,2TMMKP2D,B2V9DMN4,VTVRSEHJ,8SSL3XCG,D3K724BE,AMVF62F4,K68946TD,QVMPH63E,524MYQXT,K7V4VNVD,C6FJDYK4,Y9PG9M3L,4MEPPT9L,RGCYSLRA,DH534A3N,BK7YXE5S,DESKHWT8,7JB7E937,P5B69347,H8Q997EE,5XMHV9WW,2ECBFSBL,HCTR8SM8,GTXED4JL,296HAB78}'::TEXT[]),
    ('developer', '{7KHWMHVG,9A5454HE,GD9XFGCP,KW9GX252,LHW6KYA6,QFEQG3PN,X5WP95JX,GEXHJ7EC,4QVXAMPN,TS7HXQKK,FLC6KY6F,5MP8XVS7,RMJYW4GM,2BQKK4SW,9MGY64T5,J2QLADPR,3CNQ3Y2Y,P99KQPTA,4W79XTTN,HXY4A3X9,9GM3S8FR,TGNA5RR3,PC6M86FH,H48RSQ4Y,2G49XBMN,XWQSLQQV,GXHKLLB7,VWRRBQFM,ENYLHH5S,V4JVPQT8,JNNYR2SM,DH7KTQX3,7H9J9FC4,AKCNTLMR,LTWRJ4E5,T9SB8P3E,NMLHBH8B,2TMMKP2D,B2V9DMN4,VTVRSEHJ,8SSL3XCG,D3K724BE,AMVF62F4,K68946TD,QVMPH63E,524MYQXT,K7V4VNVD,C6FJDYK4,Y9PG9M3L,4MEPPT9L,RGCYSLRA,JQEEYYH3,3WLMX359,ETPAX83W,GH2N7BAB,DH534A3N,BK7YXE5S,DESKHWT8,7JB7E937,P5B69347,H8Q997EE,5XMHV9WW,KHM9G58J,2ECBFSBL,HCTR8SM8,GTXED4JL,296HAB78}'::TEXT[]),
    ('operator', '{7KHWMHVG,VWRRBQFM,H8Q997EE}'::TEXT[])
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
    ('readonly', '{9A5454HE,VWRRBQFM,GD9XFGCP,X5WP95JX,FLC6KY6F,9MGY64T5,4W79XTTN,PC6M86FH,XWQSLQQV,GXHKLLB7,JNNYR2SM,LTWRJ4E5,T9SB8P3E,VTVRSEHJ,K68946TD,C6FJDYK4,JQEEYYH3,DH534A3N,7JB7E937,P5B69347,H8Q997EE,2ECBFSBL}'::TEXT[]),
    ('write', '{9A5454HE,VWRRBQFM,GD9XFGCP,KW9GX252,LHW6KYA6,QFEQG3PN,X5WP95JX,GEXHJ7EC,4QVXAMPN,TS7HXQKK,FLC6KY6F,5MP8XVS7,RMJYW4GM,2BQKK4SW,9MGY64T5,J2QLADPR,3CNQ3Y2Y,P99KQPTA,4W79XTTN,HXY4A3X9,9GM3S8FR,TGNA5RR3,PC6M86FH,H48RSQ4Y,2G49XBMN,XWQSLQQV,GXHKLLB7,JNNYR2SM,DH7KTQX3,7H9J9FC4,AKCNTLMR,LTWRJ4E5,T9SB8P3E,NMLHBH8B,2TMMKP2D,B2V9DMN4,VTVRSEHJ,8SSL3XCG,D3K724BE,AMVF62F4,K68946TD,QVMPH63E,524MYQXT,K7V4VNVD,C6FJDYK4,Y9PG9M3L,4MEPPT9L,RGCYSLRA,JQEEYYH3,3WLMX359,ETPAX83W,GH2N7BAB,DH534A3N,BK7YXE5S,DESKHWT8,7JB7E937,P5B69347,H8Q997EE,2ECBFSBL,HCTR8SM8,GTXED4JL,296HAB78}'::TEXT[]),
    ('nodelete', '{9A5454HE,VWRRBQFM,GD9XFGCP,KW9GX252,LHW6KYA6,X5WP95JX,GEXHJ7EC,4QVXAMPN,FLC6KY6F,5MP8XVS7,RMJYW4GM,9MGY64T5,J2QLADPR,3CNQ3Y2Y,4W79XTTN,HXY4A3X9,9GM3S8FR,PC6M86FH,H48RSQ4Y,XWQSLQQV,GXHKLLB7,JNNYR2SM,DH7KTQX3,7H9J9FC4,LTWRJ4E5,T9SB8P3E,NMLHBH8B,2TMMKP2D,VTVRSEHJ,8SSL3XCG,D3K724BE,K68946TD,QVMPH63E,524MYQXT,C6FJDYK4,Y9PG9M3L,4MEPPT9L,JQEEYYH3,3WLMX359,ETPAX83W,DH534A3N,BK7YXE5S,7JB7E937,P5B69347,H8Q997EE,2ECBFSBL,HCTR8SM8,GTXED4JL}'::TEXT[])
) AS v(group_word, codes)
JOIN t_user_group AS g ON g.word = v.group_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY g.id, a.id;

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('guest', 'guest', 'MWYFSHGE', 1),
    (NULL, 'readonly', 'HWHQ757M', 1),
    (NULL, 'write', 'L4VAR2R9', 1),
    (NULL, 'nodelete', 'BL83CA47', 1),
    ('admin', 'admin', '8MGL5JGT', 1),
    ('developer', 'developer', 'RLY8HTNL', 1),
    ('operator', 'operator', 'YWH2RD4G', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('guest', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('readonly', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('write', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('nodelete', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('admin', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('developer', '{7KHWMHVG,KC7YYQJY}'::TEXT[]),
    ('operator', '{7KHWMHVG,KC7YYQJY}'::TEXT[])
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
