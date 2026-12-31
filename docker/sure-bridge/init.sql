\getenv app_pass BRIDGE_DB_PASSWORD
CREATE ROLE bridge LOGIN PASSWORD :'app_pass';
CREATE TABLE reports (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    created timestamptz NOT NULL DEFAULT now(),
    summary jsonb NOT NULL
);
GRANT SELECT, INSERT (summary) ON reports TO bridge;
