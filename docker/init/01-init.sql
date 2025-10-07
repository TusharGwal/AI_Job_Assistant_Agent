mkdir -Force .\docker\init | Out-Null
@'
CREATE DATABASE ai_job_assistant;
\c ai_job_assistant;
CREATE EXTENSION IF NOT EXISTS vector;
'@ | Out-File -Encoding utf8 .\docker\init\01-init.sql
