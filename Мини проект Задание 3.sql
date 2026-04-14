SELECT * FROM audio_cards;
SELECT * FROM audiobooks;
SELECT * FROM listenings;

SELECT COUNT(DISTINCT user_id) FROM audio_cards
WHERE audiobook_uuid = 'FfE3OnJS';

# 1

SELECT COUNT(DISTINCT au.user_id) FROM audio_cards au
JOIN audiobooks a ON a.uuid = au.audiobook_uuid
WHERE au.audiobook_uuid = 'FfE3OnJS';

SELECT COUNT(DISTINCT au.user_id) FROM audio_cards au
JOIN audiobooks a ON a.uuid = au.audiobook_uuid
WHERE au.audiobook_uuid = 'FfE3OnJS' AND
(au.progress/a.duration)*100 > 10;

# 2

SELECT COUNT(l.user_id), l.os_name, a.title,
DATE_PART('hours', SUM(l.finished_at - l.started_at)) AS hours
FROM listenings l
JOIN audiobooks a ON l.audiobook_uuid = a.uuid
WHERE l.is_test = 0
GROUP BY l.os_name, a.title;

# 3

SELECT COUNT(l.user_id) AS people, l.audiobook_uuid, a.title FROM listenings l
JOIN audiobooks a ON l.audiobook_uuid = a.uuid
GROUP BY l.audiobook_uuid, a.title
ORDER BY COUNT(l.user_id) DESC
LIMIT 1;

# 4

SELECT COUNT(a.user_id) AS people, a.audiobook_uuid, au.title FROM audio_cards a
JOIN audiobooks au ON a.audiobook_uuid = au.uuid
WHERE a.state = 'finished'
GROUP BY a.audiobook_uuid, au.title
ORDER BY people DESC
LIMIT 1;
