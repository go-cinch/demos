-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes reference action definitions seeded by 04-action-default-data.sql.
INSERT INTO t_role (name, word) VALUES
    ('Super', 'super');

INSERT INTO t_role_action_relation (role_id, action_id)
SELECT r.id, a.id
FROM (VALUES
    ('super', '{VQNNVPW7,RCSAXVB2,CGMQFRJY,29TGRLHR}'::TEXT[])
) AS v(role_word, codes)
JOIN t_role AS r ON r.word = v.role_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY r.id, a.id;

-- The initial super password is super.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('super', 'super', 'R7E3SXK2', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('super', '{BMBB5BGV,3WBCCPX6}'::TEXT[])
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
    ('guest', '{ELLHF7DX,C8JE89S3}'::TEXT[]),
    ('admin', '{BMBB5BGV,ELLHF7DX,5YMS2ER3,K97CN6NN,8TVFXKXY,VX6XMNQV,J3H9QS8V,FQAVC84B,F76D5X3F,DT4PEY5N,G4HWWGPB,KBE4HJDH,XBMBJ3CH,JX5NXBRR,FTB9EK5J,QTSRCD4V,DYFGEH5K,MJQWC9LJ,DH6BJDPD,S8TXTLDF,YM94J7Q2,XREFSXL9,QSQQKSRX,XMYHNN6M,9GQWN3VW,L33PXTVC,7QS898WY,6QG9Y2WP,VLLFYCFA,C8JE89S3,4SYPVC44,4NYXFWV3,W5N8LGW4,HHKHB2CN,B325WY4E,967GF2JA,8X7HKK2J,VV6XFWN6,H9S7A3CD,PVV3YX26,KKA57KPD,CVTF9SEA,VNQM7VGH,G7L6H7MW,9JD33G9N,B7DYBGDG,9YFMDJXW,488EA6LC,KH84F3MD,75T3JDFH,6CYFM6V8,WW3HCPQP,WR4WYD4Y,96YA7R5F,6MG8J545,W5YCYDM9,SVJ474WX}'::TEXT[]),
    ('developer', '{BMBB5BGV,ELLHF7DX,5YMS2ER3,K97CN6NN,8TVFXKXY,VX6XMNQV,J3H9QS8V,FQAVC84B,F76D5X3F,DT4PEY5N,G4HWWGPB,KBE4HJDH,XBMBJ3CH,JX5NXBRR,FTB9EK5J,QTSRCD4V,DYFGEH5K,MJQWC9LJ,Y8RRMJHA,FXF7GBEP,2RCSMGV2,NB2BN57E,DH6BJDPD,S8TXTLDF,YM94J7Q2,XREFSXL9,QSQQKSRX,XMYHNN6M,9GQWN3VW,TXL56WCJ,L33PXTVC,7QS898WY,6QG9Y2WP,VLLFYCFA,C8JE89S3,4SYPVC44,4NYXFWV3,W5N8LGW4,HHKHB2CN,B325WY4E,967GF2JA,8X7HKK2J,VV6XFWN6,H9S7A3CD,PVV3YX26,KKA57KPD,CVTF9SEA,VNQM7VGH,G7L6H7MW,9JD33G9N,B7DYBGDG,MXHETBA3,HMDSEAQK,QJDLAPR7,8NXY6CX2,9YFMDJXW,488EA6LC,KH84F3MD,75T3JDFH,6CYFM6V8,WW3HCPQP,WR4WYD4Y,4MQ6N4E6,96YA7R5F,6MG8J545,W5YCYDM9,SVJ474WX}'::TEXT[]),
    ('operator', '{BMBB5BGV,XMYHNN6M,WW3HCPQP}'::TEXT[])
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
    ('readonly', '{ELLHF7DX,XMYHNN6M,5YMS2ER3,J3H9QS8V,G4HWWGPB,FTB9EK5J,Y8RRMJHA,DH6BJDPD,XREFSXL9,QSQQKSRX,L33PXTVC,C8JE89S3,4SYPVC44,B325WY4E,H9S7A3CD,VNQM7VGH,MXHETBA3,9YFMDJXW,75T3JDFH,6CYFM6V8,WW3HCPQP,96YA7R5F}'::TEXT[]),
    ('write', '{ELLHF7DX,XMYHNN6M,5YMS2ER3,K97CN6NN,8TVFXKXY,VX6XMNQV,J3H9QS8V,FQAVC84B,F76D5X3F,DT4PEY5N,G4HWWGPB,KBE4HJDH,XBMBJ3CH,JX5NXBRR,FTB9EK5J,QTSRCD4V,DYFGEH5K,MJQWC9LJ,Y8RRMJHA,FXF7GBEP,2RCSMGV2,NB2BN57E,DH6BJDPD,S8TXTLDF,YM94J7Q2,XREFSXL9,QSQQKSRX,L33PXTVC,7QS898WY,6QG9Y2WP,VLLFYCFA,C8JE89S3,4SYPVC44,4NYXFWV3,W5N8LGW4,HHKHB2CN,B325WY4E,967GF2JA,8X7HKK2J,VV6XFWN6,H9S7A3CD,PVV3YX26,KKA57KPD,CVTF9SEA,VNQM7VGH,G7L6H7MW,9JD33G9N,B7DYBGDG,MXHETBA3,HMDSEAQK,QJDLAPR7,8NXY6CX2,9YFMDJXW,488EA6LC,KH84F3MD,75T3JDFH,6CYFM6V8,WW3HCPQP,96YA7R5F,6MG8J545,W5YCYDM9,SVJ474WX}'::TEXT[]),
    ('nodelete', '{ELLHF7DX,XMYHNN6M,5YMS2ER3,K97CN6NN,8TVFXKXY,J3H9QS8V,FQAVC84B,F76D5X3F,G4HWWGPB,KBE4HJDH,XBMBJ3CH,FTB9EK5J,QTSRCD4V,DYFGEH5K,Y8RRMJHA,FXF7GBEP,2RCSMGV2,DH6BJDPD,S8TXTLDF,XREFSXL9,QSQQKSRX,L33PXTVC,7QS898WY,6QG9Y2WP,C8JE89S3,4SYPVC44,4NYXFWV3,W5N8LGW4,B325WY4E,967GF2JA,8X7HKK2J,H9S7A3CD,PVV3YX26,KKA57KPD,VNQM7VGH,G7L6H7MW,9JD33G9N,MXHETBA3,HMDSEAQK,QJDLAPR7,9YFMDJXW,488EA6LC,75T3JDFH,6CYFM6V8,WW3HCPQP,96YA7R5F,6MG8J545,W5YCYDM9}'::TEXT[])
) AS v(group_word, codes)
JOIN t_user_group AS g ON g.word = v.group_word
CROSS JOIN LATERAL UNNEST(v.codes) AS assigned(code)
JOIN t_action AS a ON a.code = assigned.code
ORDER BY g.id, a.id;

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (role_id, username, code, status)
SELECT r.id, v.username, v.code, v.status
FROM (VALUES
    ('guest', 'guest', 'CR46Q5C8', 1),
    (NULL, 'readonly', 'VFXNQBFA', 1),
    (NULL, 'write', '7ED7BK2V', 1),
    (NULL, 'nodelete', 'TDA268YV', 1),
    ('admin', 'admin', 'WXVPDHS3', 1),
    ('developer', 'developer', '8MNT27M8', 1),
    ('operator', 'operator', 'ERLBN6NY', 1)
) AS v(role_word, username, code, status)
LEFT JOIN t_role AS r ON r.word = v.role_word;

INSERT INTO t_user_action_relation (user_id, action_id)
SELECT u.id, a.id
FROM (VALUES
    ('guest', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('readonly', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('write', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('nodelete', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('admin', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('developer', '{BMBB5BGV,3WBCCPX6}'::TEXT[]),
    ('operator', '{BMBB5BGV,3WBCCPX6}'::TEXT[])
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
