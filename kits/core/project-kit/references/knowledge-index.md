# Knowledge index

Reference for `project-kit` section 10. Read it for `/project-kit index`, when init or update enables an index, and when verify checks one.

Optional retrieval layer over project documents, for searching large or multimodal sources (PDF, Office files, images, tables). Backend: `rag-anything` (Python package `raganything`, built on LightRAG). It is a library installed with pip, not a skill: nothing is copied from its repository into the kit.

## Rules

- Indexing sends document content to the configured model provider (LLM and embeddings). Confirm with the user before the first index run, and say which provider receives the content.
- Confidential sources (marked `Confidential: Y` in CTX-09, contracts, SOWs, pricing) are excluded by default. They are indexed only through `search_index.contract_docs`, an opt-in that needs all of: the commercial `A` approves it by name and date; the user confirms that the content goes to the configured model provider; the files sit in `search_index.contract_docs.paths`, which are in `.gitignore`, so they never enter Git and exist only on machines of people the commercial `A` allows.
- Answers drawn from confidential sources are internal. Cite the file and clause; never put them in client-facing output or a shared page without confirmation.
- The index lives in `search_index.index_path`, is listed in `.gitignore` and is never committed. Each member builds their own index from the same repository.
- API keys and model settings come from environment variables named in the marker. The marker stores variable names, never values.
- Installing packages, downloading parser models and running an index build cost time and money. Each waits for confirmation.

## Step 1. Tooling

Written at init, or at update when the index is first enabled. Write into `.project-kit/knowledge/`:
- `README.md`: the dependency table used by `preflight.py`, Python version (3.10 to 3.13 for the default MinerU parser; use the Docling parser on newer Python), install command (`pip install raganything`, plus extras for the file types in scope), LibreOffice for Office files, the environment variables to set, and how to run ingest and query.
- `ingest.py`: reads the `search_index` block of the marker; indexes `folders` with the listed extensions, skipping `exclude`, and adds `contract_docs.paths` only when the opt-in is complete; keeps `manifest.json` in the index path with each file's path, sha256, document ID and indexed time; re-indexes changed files (delete the old document, then ingest), removes deleted files, skips unchanged ones; prints a summary of added, updated, removed, failed.
- `preflight.py`: lists the file extensions present under `folders` (after `exclude`) and checks the dependency each one needs, per the current `raganything` README. Starting point, to re-check against that README: PDF and common images need only the parser; Office files need LibreOffice; extended images need the `image` extra; TXT and MD need the `text` extra; HTML needs the Docling parser (MinerU rejects it); audio and video need their extras, ffmpeg and enabling in config. Also checks the Python version against the parser (MinerU 3.x runs on Python 3.10 to 3.13 only). Prints what is missing with the install command for the user's OS, and the files that would be skipped.
- `query.py`: takes a question and a mode (`hybrid` by default), returns the answer with the repository file paths it came from.
- `.env.example`: variable names only.

Before writing the scripts, check the current `raganything` README for its API (configuration class, document processing, deletion and query calls) and follow it. Do not rely on remembered signatures.

## Step 2. `/project-kit index`
1. If `search_index.contract_docs.enabled` is true, check the approval, the provider acknowledgement and that its paths are in `.gitignore`; stop if any is missing. Run `preflight.py`. If a dependency is missing, show it with the install command and ask whether to install it, leave those file types out of this run, or stop. Never install anything without confirmation.
2. Read the marker and the manifest. List files to add, update and remove, files skipped as confidential and files skipped for missing dependencies.
3. Show the list, the provider that will receive the content, and ask to proceed.
4. Run `ingest.py`. Report the summary and any failed files with the reason.
5. Record `search_index.last_indexed` in the marker only if the user wants it shared; otherwise the manifest is enough.

## Step 3. Using the index (all kit skills)

 Query first when the question spans many documents. Treat each hit as a pointer: open the cited file, quote or summarize from the file, and cite the file path. If the index is missing, stale or unreachable, read the files directly and say so.
