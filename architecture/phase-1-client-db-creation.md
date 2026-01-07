<h1>Phase 1: Client-Specific Database Infrastructure Creation</h1>

<hr />

<h2>1. Phase Overview</h2>
<p>
Phase 1 establishes a <strong>fully isolated, client-specific PostgreSQL database infrastructure</strong>
that acts as the foundational layer for all subsequent document ingestion, vector embedding,
and semantic retrieval operations.
</p>
<p>
This phase provisions database objects dynamically at runtime based on a client identifier
received through a controlled chat trigger.
</p>

<hr />

<h2>2. Primary Objectives</h2>
<ul>
  <li>Enforce strict tenant isolation at the database level</li>
  <li>Create client-scoped tables for vectors, metadata, and tabular data</li>
  <li>Enable semantic search via a client-specific match function</li>
  <li>Guarantee schema consistency for downstream ingestion workflows</li>
  <li>Prevent cross-client data contamination by design</li>
</ul>

<hr />

<h2>3. Trigger Mechanism</h2>

<h3>3.1 Trigger Type</h3>
<ul>
  <li>Chat-based workflow trigger</li>
</ul>

<h3>3.2 Trigger Node</h3>
<ul>
  <li>When chat message received</li>
</ul>

<h3>3.3 Required Input</h3>
<p>The trigger requires one mandatory input:</p>
<ul>
  <li>Client identifier (string)</li>
</ul>

<h3>3.4 Input Constraints</h3>
<p>The client identifier must:</p>
<ul>
  <li>Contain no spaces</li>
  <li>Contain no special characters</li>
  <li>Be lowercase or consistently formatted</li>
  <li>Be safe for direct usage in SQL object naming</li>
</ul>
<p>
This identifier is reused verbatim across all database objects created in this phase.
</p>

<hr />

<h2>4. Execution Flow Summary</h2>
<ol>
  <li>Receive client identifier via chat input</li>
  <li>Create client-specific vector documents table</li>
  <li>Create client-specific semantic match function</li>
  <li>Create client-specific document metadata table</li>
  <li>Create client-specific document rows table</li>
</ol>
<p>
Each step executes sequentially and depends on the successful completion of the previous step.
</p>

<hr />

<h2>5. Step-by-Step Infrastructure Creation</h2>

<h3>5.1 Step 1 – Client Identifier Ingestion</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Capture the client identifier</li>
  <li>Use it as a namespace for all database objects</li>
</ul>

<p><strong>System Behavior</strong></p>
<ul>
  <li>Reads the client identifier from chat input</li>
  <li>Stores it in the workflow execution context</li>
  <li>Makes it available to all subsequent SQL execution nodes</li>
</ul>

<p><strong>Design Rationale</strong></p>
<ul>
  <li>Eliminates hard-coded client references</li>
  <li>Enables dynamic onboarding of new clients</li>
  <li>Supports unlimited tenants without schema duplication</li>
</ul>

<hr />

<h3>5.2 Step 2 – Vector Documents Table Creation</h3>
<p><strong>Node Responsible</strong></p>
<ul>
  <li>Create Documents Table and Match Function</li>
</ul>

<p><strong>Purpose</strong></p>
<ul>
  <li>Create the primary vector storage table for the client</li>
</ul>

<p><strong>Table Characteristics</strong></p>
<ul>
  <li>One table per client</li>
  <li>Dedicated to vectorized document chunks</li>
</ul>

<p><strong>Logical Structure</strong></p>
<ul>
  <li>Unique row identifier</li>
  <li>Raw document text</li>
  <li>JSON-based metadata payload</li>
  <li>High-dimensional vector embedding (1536 dimensions)</li>
</ul>

<p><strong>Indexing Strategy</strong></p>
<ul>
  <li>Vector index using cosine similarity</li>
  <li>Optimized for semantic nearest-neighbor search</li>
  <li>Designed for high-performance retrieval at scale</li>
</ul>

<p><strong>Outcome</strong></p>
<ul>
  <li>Client-scoped vector table created and ready for ingestion</li>
</ul>

<hr />

<h3>5.3 Step 3 – Semantic Match Function Creation</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Enable semantic similarity search within the client’s vector dataset</li>
</ul>

<p><strong>Function Characteristics</strong></p>
<ul>
  <li>One function per client</li>
  <li>Explicitly bound to the client’s vector table</li>
  <li>Accepts query embeddings as input</li>
  <li>Returns ranked similarity results</li>
</ul>

<p><strong>Operational Behavior</strong></p>
<ul>
  <li>Computes cosine similarity between vectors</li>
  <li>Supports metadata-based filtering</li>
  <li>Limits results based on configured match count</li>
</ul>

<p><strong>Security Considerations</strong></p>
<ul>
  <li>Client-isolated execution scope</li>
  <li>No access to other tenants’ data</li>
  <li>Explicit permission boundaries enforced</li>
</ul>

<p><strong>Outcome</strong></p>
<ul>
  <li>Semantic search capability enabled for the client</li>
</ul>

<hr />

<h3>5.4 Step 4 – Document Metadata Table Creation</h3>
<p><strong>Node Responsible</strong></p>
<ul>
  <li>Create Document Metadata Table</li>
</ul>

<p><strong>Purpose</strong></p>
<ul>
  <li>Store non-vector document information</li>
  <li>Maintain document identity and provenance</li>
</ul>

<p><strong>Stored Attributes</strong></p>
<ul>
  <li>Document identifier</li>
  <li>Document title</li>
  <li>Source URL</li>
  <li>Creation timestamp</li>
  <li>Optional schema metadata for structured files</li>
</ul>

<p><strong>Design Rationale</strong></p>
<ul>
  <li>Separates metadata from vector content</li>
  <li>Enables lightweight document tracking</li>
  <li>Supports schema enrichment in later phases</li>
</ul>

<p><strong>Outcome</strong></p>
<ul>
  <li>Client-specific metadata registry created</li>
</ul>

<hr />

<h3>5.5 Step 5 – Document Rows Table Creation (Tabular Data)</h3>
<p><strong>Node Responsible</strong></p>
<ul>
  <li>Create Document Rows Table (for Tabular Data)</li>
</ul>

<p><strong>Purpose</strong></p>
<ul>
  <li>Persist structured row-level data from spreadsheets and CSV files</li>
</ul>

<p><strong>Key Characteristics</strong></p>
<ul>
  <li>One table per client</li>
  <li>Row-level granularity</li>
  <li>JSON-based storage for schema flexibility</li>
</ul>

<p><strong>Relational Integrity</strong></p>
<ul>
  <li>Each row references a document ID</li>
  <li>Maintains consistency with metadata records</li>
  <li>Enables structured querying independent of embeddings</li>
</ul>

<p><strong>Design Rationale</strong></p>
<ul>
  <li>Preserves tabular data fidelity</li>
  <li>Supports hybrid semantic and structured search</li>
  <li>Avoids flattening structured data into text blobs</li>
</ul>

<p><strong>Outcome</strong></p>
<ul>
  <li>Client-specific structured data storage initialized</li>
</ul>

<hr />

<h2>6. Database Objects Created (Per Client)</h2>

<table border="1" cellpadding="6" cellspacing="0">
  <thead>
    <tr>
      <th>Object Type</th>
      <th>Description</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Vector Table</td>
      <td>Stores document embeddings and associated text</td>
    </tr>
    <tr>
      <td>Metadata Table</td>
      <td>Tracks document identity, source, and schema</td>
    </tr>
    <tr>
      <td>Rows Table</td>
      <td>Stores structured row-level tabular data</td>
    </tr>
    <tr>
      <td>Match Function</td>
      <td>Performs semantic similarity search</td>
    </tr>
  </tbody>
</table>

<hr />

<h2>7. Idempotency and Safety Considerations</h2>
<ul>
  <li>Executed once per client onboarding</li>
  <li>Client-scoped naming prevents overlap</li>
  <li>No shared tables or functions are reused</li>
</ul>

<hr />

<h2>8. Failure Handling and Risk Mitigation</h2>
<ul>
  <li>Downstream phases are blocked on failure</li>
  <li>No partial ingestion is permitted</li>
  <li>No shared infrastructure is modified</li>
</ul>

<hr />

<h2>9. Resulting System State</h2>
<ul>
  <li>Client-specific database namespace exists</li>
  <li>Semantic search infrastructure is active but empty</li>
  <li>No documents are ingested yet</li>
  <li>System is ready for Phase 2 monitoring</li>
</ul>

<hr />

<h2>10. Phase Completion Criteria</h2>
<ul>
  <li>All client-specific tables exist</li>
  <li>Semantic match function is callable</li>
  <li>No shared tables are referenced</li>
  <li>Workflow proceeds to Phase 2 triggers</li>
</ul>

<hr />

<h2>11. Strategic Importance of Phase 1</h2>
<p>
Phase 1 defines the security, scalability, and correctness of the entire platform.
All subsequent phases assume that isolation, naming determinism, and schema foundations
have already been correctly established.
</p>

<hr />

<p><strong>End of Phase 1 – Client-Specific Database Infrastructure Creation</strong></p>

</body>
</html>
