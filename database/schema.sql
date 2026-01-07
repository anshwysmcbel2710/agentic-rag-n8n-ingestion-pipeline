-- =========================================================
-- Client-Specific Schema for Agentic RAG Pipeline
-- =========================================================
-- This file must be executed once per client during onboarding.
-- Replace <client_name> with the normalized client identifier.
-- =========================================================


-- ---------------------------------------------------------
-- 1. Vector Documents Table
-- ---------------------------------------------------------
-- Stores text chunks and their embeddings for semantic search
-- ---------------------------------------------------------

CREATE TABLE IF NOT EXISTS <client_name>_documents (
  id BIGSERIAL PRIMARY KEY,
  content TEXT NOT NULL,
  metadata JSONB NOT NULL DEFAULT '{}',
  embedding VECTOR(1536) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Vector index for fast semantic similarity search
CREATE INDEX IF NOT EXISTS <client_name>_documents_embedding_idx
ON <client_name>_documents
USING ivfflat (embedding vector_cosine_ops)
WITH (lists = 100);



-- ---------------------------------------------------------
-- 2. Document Metadata Table
-- ---------------------------------------------------------
-- Stores file-level metadata and schema information
-- ---------------------------------------------------------

CREATE TABLE IF NOT EXISTS <client_name>_document_metadata (
  id BIGSERIAL PRIMARY KEY,
  document_id TEXT NOT NULL UNIQUE,
  title TEXT NOT NULL,
  source_url TEXT,
  file_type TEXT,
  schema JSONB,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS <client_name>_document_metadata_document_id_idx
ON <client_name>_document_metadata (document_id);



-- ---------------------------------------------------------
-- 3. Document Rows Table (Structured / Tabular Data)
-- ---------------------------------------------------------
-- Stores individual rows from CSV / Excel / Sheets
-- ---------------------------------------------------------

CREATE TABLE IF NOT EXISTS <client_name>_document_rows (
  id BIGSERIAL PRIMARY KEY,
  document_id TEXT NOT NULL,
  row_data JSONB NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS <client_name>_document_rows_document_id_idx
ON <client_name>_document_rows (document_id);



-- ---------------------------------------------------------
-- 4. Referential Integrity (Logical)
-- ---------------------------------------------------------
-- Enforced at application/workflow level to allow
-- flexible ingestion and reprocessing.
-- ---------------------------------------------------------
