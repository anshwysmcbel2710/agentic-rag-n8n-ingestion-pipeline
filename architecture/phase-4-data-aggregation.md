<h1>Phase 4: Data Aggregation and Schema Management</h1>

<hr />

<h2>1. Phase Overview</h2>
<p>
Phase 4 is responsible for <strong>consolidating extracted document data into structured,
normalized, and aggregation-ready representations</strong>, with a strong focus on tabular
data originating from spreadsheets and CSV files.
</p>
<p>
This phase acts as the <strong>bridge between raw extraction (Phase 3) and AI vectorization (Phase 5)</strong>,
ensuring that both unstructured text and structured records are correctly organized,
summarized, and stored.
</p>

<hr />

<h2>2. Primary Objectives</h2>
<ul>
  <li>Aggregate multi-row structured data into unified representations</li>
  <li>Preserve row-level granularity for structured querying</li>
  <li>Generate consolidated textual summaries for embedding</li>
  <li>Detect and capture schema information for tabular files</li>
  <li>Persist structured rows into client-specific database tables</li>
</ul>

<hr />

<h2>3. Entry Preconditions</h2>
<ul>
  <li>Document content has been successfully extracted (Phase 3 complete)</li>
  <li>File type has been identified and routed correctly</li>
  <li>Row-level data exists for spreadsheet and CSV files</li>
  <li>Client-specific database tables exist (Phase 1 complete)</li>
</ul>

<hr />

<h2>4. Data Categorization Strategy</h2>

<h3>4.1 Unstructured vs Structured Data</h3>
<ul>
  <li>Unstructured data includes:
    <ul>
      <li>PDF text</li>
      <li>Google Docs text</li>
      <li>Plain text documents</li>
    </ul>
  </li>
  <li>Structured data includes:
    <ul>
      <li>Excel spreadsheets</li>
      <li>Google Sheets</li>
      <li>CSV files</li>
    </ul>
  </li>
</ul>

<h3>4.2 Processing Implications</h3>
<ul>
  <li>Unstructured data bypasses row aggregation and proceeds directly to vector processing</li>
  <li>Structured data undergoes aggregation, summarization, and schema handling</li>
</ul>

<hr />

<h2>5. Aggregation of Structured Data</h2>

<h3>5.1 Aggregation Trigger</h3>
<ul>
  <li>Aggregation is activated only for structured file types</li>
  <li>Each spreadsheet or CSV file is processed independently</li>
</ul>

<h3>5.2 Aggregation Behavior</h3>
<ul>
  <li>All extracted rows belonging to the same file are collected</li>
  <li>Row data is combined into a single aggregated dataset</li>
  <li>Individual row boundaries are preserved internally</li>
</ul>

<h3>5.3 Purpose of Aggregation</h3>
<ul>
  <li>Create a holistic view of the dataset</li>
  <li>Enable downstream summarization into text</li>
  <li>Prevent fragmented embeddings across isolated rows</li>
</ul>

<hr />

<h2>6. Data Summarization for Vectorization</h2>

<h3>6.1 Summarization Objective</h3>
<ul>
  <li>Transform aggregated structured data into a textual representation</li>
  <li>Produce AI-consumable content while retaining informational value</li>
</ul>

<h3>6.2 Summarization Process</h3>
<ul>
  <li>All aggregated row values are concatenated</li>
  <li>Field values are merged in a deterministic order</li>
  <li>No semantic interpretation is applied at this stage</li>
</ul>

<h3>6.3 Output Characteristics</h3>
<ul>
  <li>Single consolidated text block per file</li>
  <li>Optimized for embedding and semantic indexing</li>
  <li>Maintains traceability to the source dataset</li>
</ul>

<hr />

<h2>7. Schema Detection and Management</h2>

<h3>7.1 Schema Extraction</h3>
<ul>
  <li>Column headers are detected from structured files</li>
  <li>Field names are collected into a schema definition</li>
  <li>Schema is represented as a serialized structure</li>
</ul>

<h3>7.2 Schema Assignment</h3>
<ul>
  <li>Detected schema is associated with the document identifier</li>
  <li>Schema is treated as document-level metadata</li>
</ul>

<h3>7.3 Schema Update Strategy</h3>
<ul>
  <li>Existing schema metadata is updated on re-ingestion</li>
  <li>Ensures schema reflects the latest document version</li>
</ul>

<hr />

<h2>8. Structured Row Persistence</h2>

<h3>8.1 Row-Level Storage Purpose</h3>
<ul>
  <li>Enable structured queries independent of vector search</li>
  <li>Preserve exact tabular values</li>
</ul>

<h3>8.2 Storage Behavior</h3>
<ul>
  <li>Each row is inserted individually into the document rows table</li>
  <li>Rows are linked to the parent document via document identifier</li>
  <li>Row data is stored in flexible JSON format</li>
</ul>

<h3>8.3 Design Rationale</h3>
<ul>
  <li>Avoids loss of structured fidelity</li>
  <li>Supports hybrid analytics and AI use cases</li>
  <li>Allows future SQL-based reporting and filtering</li>
</ul>

<hr />

<h2>9. Metadata Synchronization</h2>

<h3>9.1 Metadata Enrichment</h3>
<ul>
  <li>Document metadata is enriched with schema information</li>
  <li>Ensures metadata completeness before vectorization</li>
</ul>

<h3>9.2 Consistency Guarantees</h3>
<ul>
  <li>Schema metadata always corresponds to the latest file version</li>
  <li>No stale schema definitions persist after updates</li>
</ul>

<hr />

<h2>10. Idempotency and Reprocessing Safety</h2>
<ul>
  <li>Old rows are removed prior to inserting new rows</li>
  <li>Aggregation always reflects the most recent extraction</li>
  <li>Repeated runs do not duplicate data</li>
</ul>

<hr />

<h2>11. Resulting System State</h2>
<ul>
  <li>Structured datasets are fully aggregated</li>
  <li>Row-level data is safely persisted</li>
  <li>Schema metadata is updated and synchronized</li>
  <li>Textual summaries are ready for embedding</li>
</ul>

<hr />

<h2>12. Phase Completion Criteria</h2>
<ul>
  <li>All structured rows are stored successfully</li>
  <li>Schema metadata is present and accurate</li>
  <li>Aggregated text output exists for vector processing</li>
  <li>Workflow transitions to Phase 5</li>
</ul>

<hr />

<h2>13. Strategic Importance of Phase 4</h2>
<p>
Phase 4 ensures that <strong>structured business data is not flattened or degraded</strong>
during AI ingestion.
</p>
<p>
By preserving both aggregated and row-level representations, this phase enables
advanced hybrid use cases combining semantic search with structured analytics.
</p>

<hr />

<p><strong>End of Phase 4 – Data Aggregation and Schema Management</strong></p>

</body>
</html>
