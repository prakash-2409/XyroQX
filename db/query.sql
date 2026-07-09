-- name: CreateOrganization :one
INSERT INTO organizations (name, webhook_secret)
VALUES ($1, $2)
RETURNING *;

-- name: GetOrganization :one
SELECT * FROM organizations
WHERE id = $1 LIMIT 1;

-- name: CreateIncident :one
INSERT INTO incidents (org_id, external_id, title, severity, status, raw_payload)
VALUES ($1, $2, $3, $4, $5, $6)
RETURNING *;

-- name: GetIncident :one
SELECT * FROM incidents
WHERE id = $1 LIMIT 1;

-- name: CreateAgentRun :one
INSERT INTO agent_runs (incident_id, status)
VALUES ($1, $2)
RETURNING *;

-- name: UpdateAgentRun :one
UPDATE agent_runs
SET status = $2, hypothesis = $3, conclusion = $4, report = $5, tokens_used = $6, duration_ms = $7, updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: CreateAgentStep :one
INSERT INTO agent_steps (agent_run_id, tool_name, input_payload, status)
VALUES ($1, $2, $3, $4)
RETURNING *;

-- name: UpdateAgentStep :one
UPDATE agent_steps
SET output_payload = $2, status = $3, duration_ms = $4
WHERE id = $1
RETURNING *;

-- name: GetRunbooksForOrg :many
SELECT * FROM runbooks
WHERE org_id = $1;
