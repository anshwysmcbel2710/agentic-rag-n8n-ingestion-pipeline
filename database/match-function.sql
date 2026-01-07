-- =========================================================
-- Client-Specific Semantic Search Function
-- =========================================================
-- Replace <client_name> with the normalized client identifier
-- =========================================================

CREATE OR REPLACE FUNCTION match_<client_name>_documents (
  query_embedding VECTOR(1536),
  match_count INT DEFAULT 10,
  filter JSONB DEFAULT '{}'
)
RETURNS TABLE (
  id BIGINT,
  content TEXT,
  metadata JSONB,
  similarity FLOAT
)
LANGUAGE plpgsql
AS $$
BEGIN
  RETURN QUERY
  SELECT
    d.id,
    d.content,
    d.metadata,
    1 - (d.embedding <=> query_embedding) AS similarity
  FROM <client_name>_documents d
  WHERE
    CASE
      WHEN filter <> '{}' THEN d.metadata @> filter
      ELSE TRUE
    END
  ORDER BY d.embedding <=> query_embedding
  LIMIT match_count;
END;
$$;



-- ---------------------------------------------------------
-- Permissions for Supabase API access
-- ---------------------------------------------------------

GRANT EXECUTE ON FUNCTION match_<client_name>_documents TO authenticated;
GRANT EXECUTE ON FUNCTION match_<client_name>_documents TO anon;
