-- 1. Change admin's password to the MD5 hash of 'oops!'
UPDATE users
SET password = '982c0381c279d139fd221fce974916e7'
WHERE username = 'admin';


-- 2. Delete the automatically generated audit log
DELETE FROM user_logs
WHERE type = 'update'
AND old_username = 'admin'
AND new_username = 'admin'
AND new_password = '982c0381c279d139fd221fce974916e7';


-- 3. Insert the fabricated audit log
INSERT INTO user_logs (
    type,
    old_username,
    new_username,
    old_password,
    new_password
)
SELECT
    'update',
    'admin',
    'admin',
    (
        SELECT new_password
        FROM user_logs
        WHERE type = 'insert'
        AND new_username = 'admin'
    ),
    (
        SELECT password
        FROM users
        WHERE username = 'emily33'
    );