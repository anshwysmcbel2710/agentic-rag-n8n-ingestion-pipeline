<h1>🏷️ Project Title</h1>
<p><strong>AGENTIC-RAG-N8N-PIPELINE</strong></p>
<p>
A multi-tenant, production-grade Agentic Retrieval-Augmented Generation (RAG) ingestion
pipeline built using n8n, Supabase (PostgreSQL + pgvector), and AI embeddings.
</p>

<hr />

<h2>🧾 Executive Summary</h2>
<p>
This project delivers an end-to-end <strong>automated document intelligence pipeline</strong>
that continuously monitors client-specific Google Drive folders, processes documents
across multiple formats, converts them into semantic embeddings, and stores them in
isolated vector databases for AI-powered retrieval.
</p>
<p>
The system is designed with enterprise principles:
</p>
<ul>
  <li>Strict client-level data isolation</li>
  <li>Event-driven ingestion and reprocessing</li>
  <li>Hybrid support for unstructured and structured data</li>
  <li>Scalable, auditable, and production-ready architecture</li>
</ul>

<hr />

<h2>📑 Table of Contents</h2>
<ol>
  <li>🧩 Project Overview</li>
  <li>🎯 Objectives & Goals</li>
  <li>✅ Acceptance Criteria</li>
  <li>💻 Prerequisites</li>
  <li>⚙️ Installation & Setup</li>
  <li>🔗 API Documentation</li>
  <li>🖥️ UI / Frontend</li>
  <li>🔢 Status Codes</li>
  <li>🚀 Features</li>
  <li>🧱 Tech Stack & Architecture</li>
  <li>🛠️ Workflow & Implementation</li>
  <li>🧪 Testing & Validation</li>
  <li>🔍 Validation Summary</li>
  <li>🧰 Verification Testing Tools & Commands</li>
  <li>🧯 Troubleshooting & Debugging</li>
  <li>🔒 Security & Secrets</li>
  <li>☁️ Deployment (Vercel)</li>
  <li>⚡ Quick-Start Cheat Sheet</li>
  <li>🧾 Usage Notes</li>
  <li>🧠 Performance & Optimization</li>
  <li>🌟 Enhancements & Features</li>
  <li>🧩 Maintenance & Future Work</li>
  <li>🏆 Key Achievements</li>
  <li>🧮 High-Level Architecture</li>
  <li>🗂️ Project Structure</li>
  <li>🧭 How to Demonstrate Live</li>
  <li>💡 Summary, Closure & Compliance</li>
</ol>

<hr />

<h2>🧩 Project Overview</h2>
<p>
The Agentic RAG n8n Pipeline functions as a backend intelligence system that transforms
raw enterprise documents into a searchable, AI-ready knowledge base.
</p>
<p>
It is fully automated and designed to operate continuously with minimal operational
overhead.
</p>

<hr />

<h2>🎯 Objectives & Goals</h2>
<ul>
  <li>Automate document ingestion without human intervention</li>
  <li>Enable semantic search and RAG-based querying</li>
  <li>Maintain strong tenant isolation per client</li>
  <li>Support frequent document updates and re-indexing</li>
  <li>Ensure data traceability and auditability</li>
</ul>

<hr />

<h2>✅ Acceptance Criteria</h2>
<ul>
  <li>New files trigger ingestion automatically</li>
  <li>Updated files reprocess without duplication</li>
  <li>Vectors are stored only in client-specific tables</li>
  <li>Semantic queries return relevant results</li>
  <li>No cross-client data exposure is possible</li>
</ul>

<hr />

<h2>💻 Prerequisites</h2>
<ul>
  <li>n8n (self-hosted or cloud)</li>
  <li>Supabase project with pgvector enabled</li>
  <li>Google Drive API credentials</li>
  <li>OpenAI embedding API access</li>
  <li>PostgreSQL 14 or newer</li>
</ul>

<hr />

<h2>⚙️ Installation & Setup</h2>
<ol>
  <li>Clone the repository</li>
  <li>Configure environment variables using <code>.env.example</code></li>
  <li>Deploy Supabase and enable pgvector</li>
  <li>Execute <code>schema.sql</code> and <code>match-function.sql</code> per client</li>
  <li>Import the n8n workflow JSON</li>
  <li>Configure Google Drive folder paths</li>
</ol>

<hr />

<h2>🔗 API Documentation</h2>
<ul>
  <li>Semantic search is exposed via Supabase RPC</li>
  <li>Function name pattern: <code>match_[client]_documents</code></li>
  <li>Inputs: query embedding, match count, metadata filter</li>
  <li>Outputs: ranked content chunks with similarity scores</li>
</ul>

<hr />

<h2>🖥️ UI / Frontend</h2>
<p>
This repository intentionally excludes a frontend.
</p>
<ul>
  <li>Designed as a backend intelligence layer</li>
  <li>Consumable by web apps, chatbots, or internal tools</li>
  <li>UI teams interact via Supabase APIs or custom services</li>
</ul>

<hr />

<h2>🔢 Status Codes</h2>
<ul>
  <li>200 – Successful request</li>
  <li>400 – Invalid input</li>
  <li>401 – Unauthorized access</li>
  <li>500 – Internal system error</li>
</ul>

<hr />

<h2>🚀 Features</h2>
<p>
The AGENTIC-RAG-N8N-PIPELINE provides a comprehensive, enterprise-grade feature set designed
for scalable, multi-tenant AI document intelligence systems.
</p>

<h3>Core Functional Features</h3>
<ul>
  <li><strong>Automated Document Ingestion</strong>
    <ul>
      <li>Event-driven ingestion triggered by Google Drive file creation and updates</li>
      <li>Zero manual intervention after initial configuration</li>
    </ul>
  </li>
  <li><strong>Multi-Format Document Support</strong>
    <ul>
      <li>PDF, Google Docs, Google Sheets</li>
      <li>Excel (XLSX), CSV, Plain Text</li>
    </ul>
  </li>
  <li><strong>Hybrid Data Handling</strong>
    <ul>
      <li>Unstructured text processed for semantic understanding</li>
      <li>Structured tabular data preserved row-by-row for analytical queries</li>
    </ul>
  </li>
  <li><strong>Client-Specific Isolation</strong>
    <ul>
      <li>Dedicated tables and vector stores per client</li>
      <li>No cross-tenant access at any stage</li>
    </ul>
  </li>
</ul>

<h3>AI & Retrieval Features</h3>
<ul>
  <li>High-quality semantic embeddings generation</li>
  <li>Cosine similarity–based vector search</li>
  <li>Metadata-filtered retrieval for scoped RAG responses</li>
  <li>Re-indexing and cleanup on document updates</li>
</ul>

<hr />

<h2>🧱 Tech Stack & Architecture</h2>

<h3>Technology Stack</h3>
<table border="1" cellpadding="6">
  <tr><th>Layer</th><th>Technology</th><th>Purpose</th></tr>
  <tr><td>Workflow Orchestration</td><td>n8n</td><td>Event-driven automation and control flow</td></tr>
  <tr><td>Storage</td><td>Supabase (PostgreSQL)</td><td>Metadata, rows, and vector persistence</td></tr>
  <tr><td>Vector Engine</td><td>pgvector</td><td>Semantic similarity search</td></tr>
  <tr><td>AI Embeddings</td><td>OpenAI</td><td>Text-to-vector transformation</td></tr>
  <tr><td>Source System</td><td>Google Drive</td><td>Document repository</td></tr>
</table>

<h3>ASCII Component Architecture</h3>
<pre>
+--------------------+
|  Google Drive      |
|  (Client Folder)   |
+---------+----------+
          |
          v
+--------------------+
| n8n Workflow       |
| (Event Triggers)   |
+---------+----------+
          |
          v
+----------------------------+
| Document Processing Layer  |
| - Extract Text             |
| - Extract Tables           |
+---------+------------------+
          |
          v
+----------------------------+
| Embedding & Chunking       |
| - Text Splitter            |
| - Embedding Generator      |
+---------+------------------+
          |
          v
+----------------------------+
| Supabase (pgvector)        |
| - Client Vector Tables     |
| - Metadata & Rows          |
+----------------------------+
</pre>

<hr />

<h2>🛠️ Workflow & Implementation</h2>

<h3>End-to-End Implementation Flow</h3>
<ol>
  <li><strong>Client Initialization</strong>
    <ul>
      <li>Create client-specific database tables</li>
      <li>Create semantic match function</li>
    </ul>
  </li>
  <li><strong>Drive Monitoring</strong>
    <ul>
      <li>File Created and File Updated triggers</li>
      <li>Loop over affected files</li>
    </ul>
  </li>
  <li><strong>Cleanup Logic</strong>
    <ul>
      <li>Delete old document rows</li>
      <li>Delete old vectors for reprocessing</li>
    </ul>
  </li>
  <li><strong>Document Download & Routing</strong>
    <ul>
      <li>Download file securely</li>
      <li>Route by MIME type</li>
    </ul>
  </li>
  <li><strong>Extraction & Aggregation</strong>
    <ul>
      <li>Extract text and tabular data</li>
      <li>Aggregate and summarize content</li>
    </ul>
  </li>
  <li><strong>Embedding & Storage</strong>
    <ul>
      <li>Generate embeddings</li>
      <li>Insert into client vector table</li>
    </ul>
  </li>
</ol>

<hr />

<h2>🧪 Testing & Validation</h2>
<table border="1" cellpadding="6">
  <tr>
    <th>ID</th>
    <th>Area</th>
    <th>Command / Action</th>
    <th>Expected Output</th>
    <th>Explanation</th>
  </tr>
  <tr>
    <td>T01</td>
    <td>Ingestion</td>
    <td>Upload document</td>
    <td>Vectors created</td>
    <td>Validates full pipeline</td>
  </tr>
  <tr>
    <td>T02</td>
    <td>Update</td>
    <td>Edit document</td>
    <td>Old vectors replaced</td>
    <td>Ensures idempotency</td>
  </tr>
</table>

<hr />

<h2>🔍 Validation Summary</h2>
<ul>
  <li>All workflow phases executed successfully</li>
  <li>No duplicate vectors detected</li>
  <li>Semantic relevance verified</li>
</ul>

<hr />

<h2>🧰 Verification Testing Tools & Command Examples</h2>
<ul>
  <li>n8n execution logs</li>
  <li>Supabase SQL editor</li>
  <li>REST clients for RPC testing</li>
</ul>

<hr />

<h2>🧯 Troubleshooting & Debugging</h2>

<h3>Common Issues & Resolutions</h3>
<table border="1" cellpadding="6">
  <tr>
    <th>Issue</th><th>Root Cause</th><th>Resolution</th>
  </tr>
  <tr>
    <td>No ingestion triggered</td>
    <td>Incorrect Drive folder path</td>
    <td>Verify trigger configuration and permissions</td>
  </tr>
  <tr>
    <td>Embeddings not stored</td>
    <td>Dimension mismatch</td>
    <td>Ensure embedding model = 1536 dimensions</td>
  </tr>
  <tr>
    <td>Duplicate vectors</td>
    <td>Cleanup logic skipped</td>
    <td>Verify delete nodes execute before insert</td>
  </tr>
</table>

<h3>Debugging Strategy</h3>
<ul>
  <li>Inspect n8n execution logs per node</li>
  <li>Validate Supabase tables after each phase</li>
  <li>Test match function manually via SQL editor</li>
</ul>

<hr />

<h2>🔒 Security & Secrets</h2>
<ul>
  <li>Secrets managed via environment variables</li>
  <li>No credentials committed to repository</li>
  <li>Client isolation enforced by schema design</li>
</ul>

<hr />

<h2>☁️ Deployment</h2>
<p>
The pipeline backend runs independently of frontend deployment.
</p>
<ul>
  <li>n8n deployed via Docker, VM, or managed cloud</li>
  <li>Supabase hosted or self-managed</li>
  <li>Frontend applications deployed on Vercel consume APIs</li>
</ul>

<h3>Deployment Flow</h3>
<ol>
  <li>Deploy Supabase and enable pgvector</li>
  <li>Deploy n8n and configure environment variables</li>
  <li>Import workflow JSON</li>
  <li>Run client onboarding SQL</li>
</ol>

<hr />

<h2>⚡ Quick-Start Cheat Sheet</h2>
<ul>
  <li>Create client schema and match function</li>
  <li>Configure Google Drive folder</li>
  <li>Upload a document</li>
  <li>Wait for ingestion completion</li>
  <li>Query semantic search via RPC</li>
</ul>

<hr />

<h2>🧾 Usage Notes</h2>
<ul>
  <li>Use one Drive folder per client</li>
  <li>Normalize client identifiers before onboarding</li>
  <li>Re-uploading files safely triggers re-indexing</li>
</ul>

<hr />

<h2>🧠 Performance & Optimization</h2>
<ul>
  <li>ivfflat index tuning for large datasets</li>
  <li>Optimal chunk sizing for retrieval accuracy</li>
  <li>Batch processing control in n8n</li>
</ul>

<hr />

<h2>🌟 Enhancements & Features</h2>
<ul>
  <li>Multi-language embedding support</li>
  <li>Streaming ingestion pipelines</li>
  <li>Advanced ranking and reranking logic</li>
</ul>

<hr />

<h2>🧩 Maintenance & Future Work</h2>
<ul>
  <li>Introduce Row-Level Security (RLS)</li>
  <li>Add ingestion health monitoring</li>
  <li>Support additional storage providers</li>
</ul>

<hr />

<h2>🏆 Key Achievements</h2>
<ul>
  <li>Fully automated Agentic RAG ingestion system</li>
  <li>Enterprise-grade multi-tenant isolation</li>
  <li>Scalable and extensible architecture</li>
</ul>

<hr />

<h2>🧮 High-Level Architecture</h2>
<pre>
[User / App]
     |
     v
[Semantic Query]
     |
     v
[Supabase RPC]
     |
     v
[Vector Search]
     |
     v
[Relevant Chunks]
     |
     v
[LLM / RAG Layer]
</pre>

<hr />

<h2>🗂️ Project Structure</h2>
<pre>
AGENTIC-RAG-N8N-PIPELINE/
├── architecture/
│   ├── phase-1-client-db-creation.md
│   ├── phase-2-drive-monitoring.md
│   ├── phase-3-document-processing.md
│   ├── phase-4-data-aggregation.md
│   ├── phase-5-embedding-processing.md
│   └── phase-6-vector-storage.md
├── database/
│   ├── schema.sql
│   └── match-function.sql
├── screenshots/
│   ├── connections/
│   │   ├── 01-google-drive-credentials-and-permissions.png
│   │   ├── 02-supabase-database-connection-settings.png
│   │   ├── 03-postgres-node-configuration.png
│   │   ├── 04-openai-embeddings-node-settings.png
│   │   └── 05-n8n-global-and-workflow-settings.png
│   ├── phase-1-client-db-creation/
│   │   ├── overview.png
│   │   └── workflow-nodes.png
│   ├── phase-2-drive-monitoring/
│   │   ├── cleanup-logic.png
│   │   └── triggers.png
│   ├── phase-3-document-processing/
│   │   ├── extraction-nodes.png
│   │   └── switch-routing.png
│   ├── phase-4-data-aggregation/
│   │   ├── aggregation-flow.png
│   │   └── schema-handling.png
│   ├── phase-5-embedding-processing/
│   │   ├── chunking.png
│   │   └── embeddings.png
│   └── phase-6-vector-storage/
│       └── supabase-insert.png
├── workflows/
│   └── agentic-rag-ingestion.n8n.json
├── .env.example
├── .gitignore
└── README.html
</pre>

<hr />

<h2>💡 Summary, Closure & Compliance</h2>
<p>
This project delivers a robust, compliant, and enterprise-ready Agentic RAG ingestion
platform. The architecture ensures scalability, security, and correctness while aligning
with modern AI, data engineering, and cloud best practices.
</p>
<p>
It is suitable for production deployment, client demonstrations, and long-term extension
as an organizational knowledge intelligence backbone.
</p>

<p><strong>End of README</strong></p>

</body>
</html>
