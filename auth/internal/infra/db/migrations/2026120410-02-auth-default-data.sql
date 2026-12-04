-- +migrate Up
-- Required super account and role in both seed modes.
-- Assignment codes are resolved by the following action seed migration before startup completes.
INSERT INTO t_role (id, name, word, action) VALUES
    (1, 'Super', 'super', 'LKLC5AAE,ACMEXPXV');

-- The initial super password is super.
INSERT INTO t_user (id, role_id, username, code, password, status, action) VALUES
    (1, 1, 'super', '9KPJ8BMG', '$2a$10$Wx41MADqB3kuLD/bdD8DIeph55Oeo9HABKGt2p2ilqdkHAfZ7EGPm', 1, 'H6AY225Y,KL3XP5YL');

-- Additional example identities are included only when only_super=false.
INSERT INTO t_role (id, name, word, action) VALUES
    (2, 'Guest', 'guest', '6EHQ3V7L,ABKB37MN'),
    (3, 'Admin', 'admin', 'H6AY225Y,6EHQ3V7L,H3SECMN7,2Y8RMMGH,YYHR7P77,S69BW5LL,6M3HQTSR,GYKYVXJH,NXJGQ87T,MW7MF5SX,7PE4B3E5,68VRKVFM,3QSE49CD,YDW2RYJQ,GN3R822E,ST98JJCL,AA9BV8AV,2MQF6RNY,L9XXDMWM,4Q29CHEJ,WRLVFSW8,BVYLLVY3,VL2WAVDD,SR58JK35,B4GEB83N,ABKB37MN,W85MDJ92,27PRY3SC,S6C62GCR,9FSTLBEF,RKRAXVD2,8B39RMM8,DYKFNRMQ,RK4Q5C64,MF9NB8AH,C5W4MA8C,6HSWX2F4,4WTK3A9B,M6NYR5EX,VGY6FJ54,5428PYLN,CPJ8W5PL,XYWVDTKN,AX7CQHQE,R85J3J5J,HTA6YNNF,M8DSK2CA,YBD2GC5D,A625267Y'),
    (4, 'Developer', 'developer', 'H6AY225Y,6EHQ3V7L,H3SECMN7,2Y8RMMGH,YYHR7P77,S69BW5LL,6M3HQTSR,GYKYVXJH,NXJGQ87T,MW7MF5SX,7PE4B3E5,68VRKVFM,3QSE49CD,YDW2RYJQ,GN3R822E,ST98JJCL,AA9BV8AV,2MQF6RNY,4FJ3TEVF,J4MCSFMA,JX6B4VDN,DRTLR7WW,L9XXDMWM,4Q29CHEJ,WRLVFSW8,BVYLLVY3,VL2WAVDD,SR58JK35,B4GEB83N,CC4XY3SH,ABKB37MN,W85MDJ92,27PRY3SC,S6C62GCR,9FSTLBEF,RKRAXVD2,8B39RMM8,DYKFNRMQ,RK4Q5C64,MF9NB8AH,C5W4MA8C,6HSWX2F4,4WTK3A9B,M6NYR5EX,VGY6FJ54,5428PYLN,CPJ8W5PL,TARCFE3E,3925FHV4,QFAL9R8S,J25KLXXE,XYWVDTKN,AX7CQHQE,R85J3J5J,HTA6YNNF,M8DSK2CA,YBD2GC5D,A625267Y,7QT5EB6S'),
    (5, 'Operator', 'operator', 'H6AY225Y,SR58JK35,YBD2GC5D');

-- Demo groups cover all ordinary admin pages, including workspace, dictionaries,
-- message management and both audit pages. Developer/catalog publishing remains
-- a separate capability of the Developer role, never implied by a demo tier.
-- Read Only: read. Read Write: read/create/update/delete. No Delete: read/create/update.
-- Personal account, inbox and session defaults remain assigned directly below.
INSERT INTO t_user_group (id, name, word, action) VALUES
    (1, 'Read Only', 'readonly', '6EHQ3V7L,SR58JK35,H3SECMN7,6M3HQTSR,7PE4B3E5,GN3R822E,4FJ3TEVF,L9XXDMWM,BVYLLVY3,VL2WAVDD,ABKB37MN,W85MDJ92,RKRAXVD2,MF9NB8AH,M6NYR5EX,TARCFE3E,XYWVDTKN,HTA6YNNF,M8DSK2CA,YBD2GC5D'),
    (2, 'Read Write', 'write', '6EHQ3V7L,SR58JK35,H3SECMN7,2Y8RMMGH,YYHR7P77,S69BW5LL,6M3HQTSR,GYKYVXJH,NXJGQ87T,MW7MF5SX,7PE4B3E5,68VRKVFM,3QSE49CD,YDW2RYJQ,GN3R822E,ST98JJCL,AA9BV8AV,2MQF6RNY,4FJ3TEVF,J4MCSFMA,JX6B4VDN,DRTLR7WW,L9XXDMWM,4Q29CHEJ,WRLVFSW8,BVYLLVY3,VL2WAVDD,ABKB37MN,W85MDJ92,27PRY3SC,S6C62GCR,9FSTLBEF,RKRAXVD2,8B39RMM8,DYKFNRMQ,RK4Q5C64,MF9NB8AH,C5W4MA8C,6HSWX2F4,4WTK3A9B,M6NYR5EX,VGY6FJ54,5428PYLN,CPJ8W5PL,TARCFE3E,3925FHV4,QFAL9R8S,J25KLXXE,XYWVDTKN,AX7CQHQE,R85J3J5J,HTA6YNNF,M8DSK2CA,YBD2GC5D'),
    (3, 'No Delete', 'nodelete', '6EHQ3V7L,SR58JK35,H3SECMN7,2Y8RMMGH,YYHR7P77,6M3HQTSR,GYKYVXJH,NXJGQ87T,7PE4B3E5,68VRKVFM,3QSE49CD,GN3R822E,ST98JJCL,AA9BV8AV,4FJ3TEVF,J4MCSFMA,JX6B4VDN,L9XXDMWM,4Q29CHEJ,BVYLLVY3,VL2WAVDD,ABKB37MN,W85MDJ92,27PRY3SC,S6C62GCR,RKRAXVD2,8B39RMM8,DYKFNRMQ,MF9NB8AH,C5W4MA8C,6HSWX2F4,M6NYR5EX,VGY6FJ54,5428PYLN,TARCFE3E,3925FHV4,QFAL9R8S,XYWVDTKN,AX7CQHQE,HTA6YNNF,M8DSK2CA,YBD2GC5D');

-- Local seed credentials intentionally use the username as the password.
INSERT INTO t_user (id, role_id, username, code, password, status, action) VALUES
    (2, 2, 'guest', '9LTV552Y', '$2a$10$DzWbkb12WHoyj5UPIAdHBOYXFi6jn5gzQRUoOU8c6oZ9XJx9w6Tju', 1, 'H6AY225Y,KL3XP5YL'),
    (3, NULL, 'readonly', 'PHDVQJSP', '$2a$10$e5bhTbZUo8JLBWOfxWY7A.BpiGCTgvV3PxIhPozM9UolwFuENjIZi', 1, 'H6AY225Y,KL3XP5YL'),
    (4, NULL, 'write', 'CMBLFK3G', '$2a$10$SB4cqKKE5t9ACvMXtHaJuOafN1nvJgdK.5XxVAITBCSsU.gSNTbAm', 1, 'H6AY225Y,KL3XP5YL'),
    (5, NULL, 'nodelete', '7J3YG9NY', '$2a$10$.QZNNNrOuEdPvV0UdYwEae942Bb7Hr28Zb0vrbBRocHUkSpqk/Uqu', 1, 'H6AY225Y,KL3XP5YL'),
    (6, 3, 'admin', '4SKG9SS3', '$2a$10$30p0/2rXDEQMlENvObbsOOWEcQ/UtK7HwTnSph0OWg9YSXWWWADjm', 1, 'H6AY225Y,KL3XP5YL'),
    (7, 4, 'developer', 'AMYXVACQ', '$2a$10$27TEL7BVoUIC1eBQaOsIueLPuoID2VA.2aIXAy4kcI5e3IaxwDIl.', 1, 'H6AY225Y,KL3XP5YL'),
    (8, 5, 'operator', 'XEPD33R4', '$2a$10$ibw1wSobR/4DJhrPPey6.ekHt/1XuPwzf16D.MUpWQQHHz9k/yGJe', 1, 'H6AY225Y,KL3XP5YL');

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
