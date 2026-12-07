-- Actualiza el esquema creado por V1 sin eliminar tablas ni datos existentes.

ALTER TABLE projects
    ADD COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN title SET NOT NULL,
    ALTER COLUMN estimate TYPE DECIMAL(10, 2)
        USING ROUND(estimate, 2),
    ALTER COLUMN estimate SET DEFAULT 0;

ALTER TABLE skills
    ADD COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN description SET NOT NULL;

-- Conserva id_skill y states por compatibilidad con la aplicación existente.
-- id_project se rellena usando la relación usuario -> habilidad -> proyecto.
ALTER TABLE users
    ADD COLUMN id_project INTEGER,
    ADD COLUMN status VARCHAR(100),
    ADD COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ALTER COLUMN fullname TYPE VARCHAR(100),
    ALTER COLUMN fullname SET NOT NULL,
    ALTER COLUMN email SET NOT NULL;

UPDATE users
SET status = COALESCE(NULLIF(states, ''), 'ACTIVE');

ALTER TABLE users
    ALTER COLUMN status TYPE VARCHAR(30),
    ALTER COLUMN status SET DEFAULT 'ACTIVE',
    ALTER COLUMN status SET NOT NULL;

UPDATE users AS u
SET id_project = s.id_project
FROM skills AS s
WHERE u.id_skill = s.id;

ALTER TABLE users
    ALTER COLUMN id_project SET NOT NULL,
    ADD CONSTRAINT fk_user_project
        FOREIGN KEY (id_project) REFERENCES projects(id),
    ADD CONSTRAINT uq_users_email UNIQUE (email);

ALTER TABLE skills
    DROP CONSTRAINT skills_id_project_fkey,
    ADD CONSTRAINT fk_skill_project
        FOREIGN KEY (id_project) REFERENCES projects(id)
        ON DELETE CASCADE;