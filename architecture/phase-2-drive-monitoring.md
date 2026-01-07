<h1>Phase 2: Google Drive Folder Monitoring and Event Detection</h1>

<hr />

<h2>1. Phase Overview</h2>
<p>
Phase 2 is responsible for <strong>continuously monitoring a client-specific Google Drive folder</strong>
and triggering the document ingestion pipeline whenever files are created or updated.
</p>
<p>
This phase acts as the <strong>event-driven entry point</strong> for all document processing activities
and ensures that the system remains synchronized with the client’s live document repository.
</p>

<hr />

<h2>2. Primary Objectives</h2>
<ul>
  <li>Monitor a designated Google Drive folder in near real-time</li>
  <li>Detect both new file uploads and existing file updates</li>
  <li>Trigger downstream ingestion workflows automatically</li>
  <li>Ensure no document changes are missed</li>
  <li>Maintain strict client isolation during monitoring</li>
</ul>

<hr />

<h2>3. Trigger Architecture</h2>

<h3>3.1 Trigger Type</h3>
<ul>
  <li>Polling-based Google Drive triggers</li>
</ul>

<h3>3.2 Trigger Nodes Used</h3>
<ul>
  <li>File Created (Google Drive Trigger)</li>
  <li>File Updated (Google Drive Trigger)</li>
</ul>

<h3>3.3 Polling Configuration</h3>
<ul>
  <li>Polling frequency set to execute every minute</li>
  <li>Ensures timely detection of file system changes</li>
  <li>Balances responsiveness with API usage limits</li>
</ul>

<hr />

<h2>4. Folder Scoping and Client Isolation</h2>

<h3>4.1 Folder Binding</h3>
<ul>
  <li>Each trigger is bound to a specific Google Drive folder</li>
  <li>The folder represents a single client’s document repository</li>
  <li>Folder URL or identifier is configured per client instance</li>
</ul>

<h3>4.2 Isolation Guarantees</h3>
<ul>
  <li>One folder corresponds to one client</li>
  <li>No shared folders across clients</li>
  <li>Prevents cross-client document ingestion</li>
</ul>

<hr />

<h2>5. Event Coverage Strategy</h2>

<h3>5.1 File Creation Events</h3>
<p>
The <strong>File Created</strong> trigger activates when:
</p>
<ul>
  <li>A new document is uploaded to the monitored folder</li>
  <li>A new Google Doc, Sheet, PDF, or CSV is created</li>
</ul>

<h3>5.2 File Update Events</h3>
<p>
The <strong>File Updated</strong> trigger activates when:
</p>
<ul>
  <li>An existing document is modified</li>
  <li>File content, metadata, or structure changes</li>
</ul>

<h3>5.3 Dual-Trigger Rationale</h3>
<ul>
  <li>Ensures complete coverage of all document lifecycle events</li>
  <li>Prevents missed updates due to file overwrites</li>
  <li>Guarantees re-indexing on every meaningful change</li>
</ul>

<hr />

<h2>6. Initial Event Handling Flow</h2>

<h3>6.1 Event Reception</h3>
<ul>
  <li>Trigger detects a file creation or update event</li>
  <li>Google Drive metadata is fetched automatically</li>
  <li>File identifier, name, type, and URL are captured</li>
</ul>

<h3>6.2 Batch Control</h3>
<ul>
  <li>Events are passed into a batch-processing controller</li>
  <li>Ensures files are processed sequentially</li>
  <li>Prevents race conditions during ingestion</li>
</ul>

<hr />

<h2>7. Loop and Item Management</h2>

<h3>7.1 Loop Over Items</h3>
<ul>
  <li>Each detected file is treated as an independent item</li>
  <li>Processing occurs one file at a time</li>
  <li>Failure in one item does not block others</li>
</ul>

<h3>7.2 Design Rationale</h3>
<ul>
  <li>Improves reliability for high-volume folders</li>
  <li>Allows granular error handling per document</li>
  <li>Supports future parallelization strategies</li>
</ul>

<hr />

<h2>8. Metadata Normalization</h2>

<h3>8.1 File Identity Assignment</h3>
<ul>
  <li>File ID is extracted from Google Drive metadata</li>
  <li>File name, MIME type, and URL are normalized</li>
  <li>Values are stored in a structured internal format</li>
</ul>

<h3>8.2 Standardized Metadata Fields</h3>
<ul>
  <li>File identifier</li>
  <li>File type (MIME)</li>
  <li>File title</li>
  <li>File access URL</li>
</ul>

<hr />

<h2>9. Data Cleanup Preparation</h2>

<h3>9.1 Re-indexing Strategy</h3>
<ul>
  <li>Every file update triggers a full re-processing cycle</li>
  <li>Old records associated with the file are removed</li>
  <li>Prevents duplicate embeddings and stale data</li>
</ul>

<h3>9.2 Cleanup Scope</h3>
<ul>
  <li>Old vector records linked to the file</li>
  <li>Old structured row entries for tabular files</li>
</ul>

<p>
Actual deletion operations are executed in downstream phases,
but Phase 2 prepares the workflow context for safe cleanup.
</p>

<hr />

<h2>10. Supported File Types (Detection Level)</h2>
<ul>
  <li>PDF documents</li>
  <li>Google Docs</li>
  <li>Google Sheets</li>
  <li>Microsoft Excel files</li>
  <li>CSV files</li>
</ul>

<p>
File-type-specific processing is deferred to Phase 3,
but detection is validated at this stage.
</p>

<hr />

<h2>11. Failure Handling and Resilience</h2>

<ul>
  <li>Trigger failures do not corrupt database state</li>
  <li>Polling resumes automatically on transient errors</li>
  <li>Unprocessed files remain in Drive and are retried</li>
</ul>

<hr />

<h2>12. Resulting System State</h2>
<ul>
  <li>Document events are detected reliably</li>
  <li>Each file is queued for controlled ingestion</li>
  <li>Workflow context contains clean, normalized metadata</li>
  <li>System is ready for document download and parsing</li>
</ul>

<hr />

<h2>13. Phase Completion Criteria</h2>
<ul>
  <li>File creation and update triggers are active</li>
  <li>Client folder is monitored continuously</li>
  <li>Events successfully enter the ingestion pipeline</li>
  <li>Workflow transitions to Phase 3</li>
</ul>

<hr />

<h2>14. Strategic Importance of Phase 2</h2>
<p>
Phase 2 transforms the system from a static ingestion tool
into a <strong>live, event-driven document intelligence platform</strong>.
</p>
<p>
All downstream automation depends on the correctness,
coverage, and reliability of this monitoring layer.
</p>

<hr />

<p><strong>End of Phase 2 – Google Drive Folder Monitoring and Event Detection</strong></p>

</body>
</html>
