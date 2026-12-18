-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes reference action definitions seeded by 04-action-default-data.sql.
INSERT INTO t_role (name, word) VALUES
    ('Super', 'super');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('super', '{X686GVFP,6LJM7Y9H,GG73WRM5,PQ3DCJTR}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- The initial super password is super.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('super', 'super', 'J438FC25', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('super', '{H2SA5AHW,NBHQ7BK4}'::TEXT[])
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
    ('guest', '{JYHQMDJF,RCPT78YD}'::TEXT[]),
    ('admin', '{H2SA5AHW,JYHQMDJF,84SC9FFB,S4PFWHBF,WPTP7JNS,D8E7XGH5,HG65BEQL,5DM6K4N7,C8AYYCBG,K4QWNAV8,4DNKLVRA,GKJKHW7K,FNAFGK5H,5T55EQ78,9EEJ8DST,H4FXR6JH,KLCM56X2,XSHDGMWH,BBN739YH,7FMYFTXL,9AS6RB32,7YDNCLSX,JJRFELGH,PTX6JQCH,D8WAP65F,8DJ6RDCG,XMKNQYYK,8HNBFESY,LJTMGVKH,RCPT78YD,VACWQL52,4QLX54YB,KMQW82RG,XKK3MJ27,7X7MAVYT,CRN5QY8A,8D2CBJJ7,NDQB6VJH,YRG66SDH,XATJTLNT,S87NGCJG,RWGGRYBF,NC26Y9DX,BVAKV82X,CDQWYC6P,8666HVQL,QQVYPX62,SXERA4EK,G75HQAXX,G2552X69,78VJC2DN,9XATF5B7,FSADWVTY,LQJM57QW,X4YH2JQ7,QNE35QRB,TRDS8HQG}'::TEXT[]),
    ('developer', '{H2SA5AHW,JYHQMDJF,84SC9FFB,S4PFWHBF,WPTP7JNS,D8E7XGH5,HG65BEQL,5DM6K4N7,C8AYYCBG,K4QWNAV8,4DNKLVRA,GKJKHW7K,FNAFGK5H,5T55EQ78,9EEJ8DST,H4FXR6JH,KLCM56X2,XSHDGMWH,JQE6LP8J,26GMN39S,QQSBAXV2,NHD8DG4H,BBN739YH,7FMYFTXL,9AS6RB32,7YDNCLSX,JJRFELGH,PTX6JQCH,D8WAP65F,79RSGJ9H,8DJ6RDCG,XMKNQYYK,8HNBFESY,LJTMGVKH,RCPT78YD,VACWQL52,4QLX54YB,KMQW82RG,XKK3MJ27,7X7MAVYT,CRN5QY8A,8D2CBJJ7,NDQB6VJH,YRG66SDH,XATJTLNT,S87NGCJG,RWGGRYBF,NC26Y9DX,BVAKV82X,CDQWYC6P,8666HVQL,9CK8AJRP,F4VME5B3,PR8L5KBV,N2RCB8HF,QQVYPX62,SXERA4EK,G75HQAXX,G2552X69,78VJC2DN,9XATF5B7,FSADWVTY,X8M3T8RP,LQJM57QW,X4YH2JQ7,QNE35QRB,TRDS8HQG}'::TEXT[]),
    ('operator', '{H2SA5AHW,PTX6JQCH,9XATF5B7}'::TEXT[])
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
    ('readonly', '{JYHQMDJF,PTX6JQCH,84SC9FFB,HG65BEQL,4DNKLVRA,9EEJ8DST,JQE6LP8J,BBN739YH,7YDNCLSX,JJRFELGH,8DJ6RDCG,RCPT78YD,VACWQL52,7X7MAVYT,YRG66SDH,NC26Y9DX,9CK8AJRP,QQVYPX62,G2552X69,78VJC2DN,9XATF5B7,LQJM57QW}'::TEXT[]),
    ('write', '{JYHQMDJF,PTX6JQCH,84SC9FFB,S4PFWHBF,WPTP7JNS,D8E7XGH5,HG65BEQL,5DM6K4N7,C8AYYCBG,K4QWNAV8,4DNKLVRA,GKJKHW7K,FNAFGK5H,5T55EQ78,9EEJ8DST,H4FXR6JH,KLCM56X2,XSHDGMWH,JQE6LP8J,26GMN39S,QQSBAXV2,NHD8DG4H,BBN739YH,7FMYFTXL,9AS6RB32,7YDNCLSX,JJRFELGH,8DJ6RDCG,XMKNQYYK,8HNBFESY,LJTMGVKH,RCPT78YD,VACWQL52,4QLX54YB,KMQW82RG,XKK3MJ27,7X7MAVYT,CRN5QY8A,8D2CBJJ7,NDQB6VJH,YRG66SDH,XATJTLNT,S87NGCJG,RWGGRYBF,NC26Y9DX,BVAKV82X,CDQWYC6P,8666HVQL,9CK8AJRP,F4VME5B3,PR8L5KBV,N2RCB8HF,QQVYPX62,SXERA4EK,G75HQAXX,G2552X69,78VJC2DN,9XATF5B7,LQJM57QW,X4YH2JQ7,QNE35QRB,TRDS8HQG}'::TEXT[]),
    ('nodelete', '{JYHQMDJF,PTX6JQCH,84SC9FFB,S4PFWHBF,WPTP7JNS,HG65BEQL,5DM6K4N7,C8AYYCBG,4DNKLVRA,GKJKHW7K,FNAFGK5H,9EEJ8DST,H4FXR6JH,KLCM56X2,JQE6LP8J,26GMN39S,QQSBAXV2,BBN739YH,7FMYFTXL,7YDNCLSX,JJRFELGH,8DJ6RDCG,XMKNQYYK,8HNBFESY,RCPT78YD,VACWQL52,4QLX54YB,KMQW82RG,7X7MAVYT,CRN5QY8A,8D2CBJJ7,YRG66SDH,XATJTLNT,S87NGCJG,NC26Y9DX,BVAKV82X,CDQWYC6P,9CK8AJRP,F4VME5B3,PR8L5KBV,QQVYPX62,SXERA4EK,G2552X69,78VJC2DN,9XATF5B7,LQJM57QW,X4YH2JQ7,QNE35QRB}'::TEXT[])
) AS v(group_word, codes)
JOIN t_user_group AS g ON g.word = v.group_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY g.id, a.id;

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('guest', 'guest', 'Q9KSM64K', 1),
    (NULL, 'readonly', 'NKC8BDS6', 1),
    (NULL, 'write', 'M6DANK8K', 1),
    (NULL, 'nodelete', 'RSP7JMMF', 1),
    ('admin', 'admin', 'NAME4VR5', 1),
    ('developer', 'developer', 'N8QBMXYX', 1),
    ('operator', 'operator', 'B576XEBS', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('guest', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('readonly', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('write', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('nodelete', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('admin', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('developer', '{H2SA5AHW,NBHQ7BK4}'::TEXT[]),
    ('operator', '{H2SA5AHW,NBHQ7BK4}'::TEXT[])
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
