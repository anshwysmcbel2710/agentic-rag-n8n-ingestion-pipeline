<h1>Phase 3: Document Processing and Content Extraction</h1>

<hr />

<h2>1. Phase Overview</h2>
<p>
Phase 3 is responsible for <strong>downloading client documents from Google Drive, identifying their file types,
and extracting usable content</strong> in a format suitable for downstream aggregation, embedding, and storage.
</p>
<p>
This phase converts raw files into <strong>normalized textual and structured representations</strong>,
forming the first transformation layer between external document sources and internal AI-ready data.
</p>

<hr />

<h2>2. Primary Objectives</h2>
<ul>
  <li>Download documents securely using Google Drive APIs</li>
  <li>Identify document type using MIME metadata</li>
  <li>Route files to appropriate extraction pipelines</li>
  <li>Extract clean, machine-readable content</li>
  <li>Preserve document structure where applicable</li>
</ul>

<hr />

<h2>3. Entry Preconditions</h2>
<ul>
  <li>Client-specific database infrastructure exists (Phase 1 complete)</li>
  <li>File creation or update event detected (Phase 2 complete)</li>
  <li>File metadata normalized and available in workflow context</li>
</ul>

<hr />

<h2>4. Document Download Process</h2>

<h3>4.1 Download Trigger</h3>
<ul>
  <li>Each file entering Phase 3 is processed individually</li>
  <li>Download operation is executed once per file</li>
</ul>

<h3>4.2 Download Behavior</h3>
<ul>
  <li>File is fetched using its unique Google Drive file identifier</li>
  <li>Google-native formats are converted to plain text where required</li>
  <li>Binary files are passed to extraction engines</li>
</ul>

<h3>4.3 Output State</h3>
<ul>
  <li>Raw file content is available locally within the workflow execution</li>
  <li>Original file metadata remains attached to the execution context</li>
</ul>

<hr />

<h2>5. File Type Detection and Routing</h2>

<h3>5.1 Routing Mechanism</h3>
<ul>
  <li>A centralized decision router evaluates the file MIME type</li>
  <li>Each file is routed to exactly one extraction path</li>
</ul>

<h3>5.2 Supported File Categories</h3>
<ul>
  <li>PDF documents</li>
  <li>Google Docs</li>
  <li>Google Sheets</li>
  <li>Microsoft Excel files</li>
  <li>CSV files</li>
</ul>

<h3>5.3 Routing Guarantees</h3>
<ul>
  <li>No file is processed by multiple extractors</li>
  <li>Unsupported formats fall back to plain-text handling</li>
  <li>Deterministic routing prevents inconsistent outputs</li>
</ul>

<hr />

<h2>6. Extraction Pipelines</h2>

<h3>6.1 PDF Document Extraction</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Extract textual content from PDF files</li>
</ul>

<p><strong>Processing Behavior</strong></p>
<ul>
  <li>Reads PDF binary content</li>
  <li>Extracts text while preserving logical order</li>
  <li>Ignores non-textual artifacts</li>
</ul>

<p><strong>Output</strong></p>
<ul>
  <li>Plain text representation of the PDF content</li>
</ul>

<hr />

<h3>6.2 Google Docs and Plain Text Extraction</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Convert document-style files into normalized text</li>
</ul>

<p><strong>Processing Behavior</strong></p>
<ul>
  <li>Google Docs are converted to plain text during download</li>
  <li>Formatting is flattened for AI compatibility</li>
</ul>

<p><strong>Output</strong></p>
<ul>
  <li>Clean, continuous text suitable for chunking</li>
</ul>

<hr />

<h3>6.3 Excel and Google Sheets Extraction</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Extract structured tabular data from spreadsheets</li>
</ul>

<p><strong>Processing Behavior</strong></p>
<ul>
  <li>Each row is extracted as a structured record</li>
  <li>Column headers are detected automatically</li>
  <li>Data types are inferred implicitly</li>
</ul>

<p><strong>Output</strong></p>
<ul>
  <li>Row-level structured data</li>
  <li>Column schema information</li>
</ul>

<hr />

<h3>6.4 CSV File Extraction</h3>
<p><strong>Purpose</strong></p>
<ul>
  <li>Parse delimited text files into structured records</li>
</ul>

<p><strong>Processing Behavior</strong></p>
<ul>
  <li>Delimiter detection is applied automatically</li>
  <li>Each row is parsed independently</li>
  <li>Headers are identified when present</li>
</ul>

<p><strong>Output</strong></p>
<ul>
  <li>Structured row data</li>
  <li>Detected column schema</li>
</ul>

<hr />

<h2>7. Metadata Preservation</h2>

<h3>7.1 File-Level Metadata</h3>
<ul>
  <li>File identifier</li>
  <li>File title</li>
  <li>File type</li>
  <li>Source URL</li>
</ul>

<h3>7.2 Association Strategy</h3>
<ul>
  <li>All extracted content remains linked to the originating file</li>
  <li>Metadata is propagated unchanged to downstream phases</li>
</ul>

<hr />

<h2>8. Error Handling and Fault Tolerance</h2>
<ul>
  <li>Corrupt or unreadable files do not halt the workflow</li>
  <li>Failures are isolated to the affected file</li>
  <li>Other documents continue processing normally</li>
</ul>

<hr />

<h2>9. Resulting System State</h2>
<ul>
  <li>Raw documents are converted into usable content</li>
  <li>Textual and structured data are normalized</li>
  <li>File context is preserved for downstream logic</li>
  <li>System is prepared for aggregation and schema handling</li>
</ul>

<hr />

<h2>10. Phase Completion Criteria</h2>
<ul>
  <li>Document content is successfully extracted</li>
  <li>File type routing completes without ambiguity</li>
  <li>Metadata remains intact and consistent</li>
  <li>Workflow transitions to Phase 4</li>
</ul>

<hr />

<h2>11. Strategic Importance of Phase 3</h2>
<p>
Phase 3 is the <strong>transformation boundary</strong> between raw external files
and structured internal intelligence.
</p>
<p>
Accuracy, consistency, and completeness at this stage directly determine
the quality of embeddings, search relevance, and AI responses in later phases.
</p>

<hr />

<p><strong>End of Phase 3 – Document Processing and Content Extraction</strong></p>

</body>
</html>
