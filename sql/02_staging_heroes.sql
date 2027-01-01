CREATE TABLE IF NOT EXISTS staging.heroes (
    id                INT PRIMARY KEY,
    name              TEXT NOT NULL,
    class_name        TEXT,
    hero_type         TEXT,
    complexity        INT,
    player_selectable BOOLEAN,
    disabled          BOOLEAN,
    in_development    BOOLEAN
);

INSERT INTO staging.heroes
SELECT
    (h ->> 'id')::INT,
    h ->> 'name',
    h ->> 'class_name',
    h ->> 'hero_type',
    (h ->> 'complexity')::INT,
    (h ->> 'player_selectable')::BOOLEAN,
    (h ->> 'disabled')::BOOLEAN,
    (h ->> 'in_development')::BOOLEAN
FROM (
    SELECT data FROM raw.heroes ORDER BY load_id DESC LIMIT 1
) AS last_load
CROSS JOIN LATERAL jsonb_array_elements(last_load.data) AS h
ON CONFLICT (id) DO UPDATE SET
    name              = EXCLUDED.name,
    class_name        = EXCLUDED.class_name,
    hero_type         = EXCLUDED.hero_type,
    complexity        = EXCLUDED.complexity,
    player_selectable = EXCLUDED.player_selectable,
    disabled          = EXCLUDED.disabled,
    in_development    = EXCLUDED.in_development;