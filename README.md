# Security AI Analyst

LLM-driven **Semantic Firewall** prototype: classifies HTTP-like request payloads as **BLOCK** or **SAFE** using an LLM (OpenAI) or a mock signature-based analyzer.

- Synthetic labeled logs (SQLi, XSS, Shellshock, path traversal, SSRF, RCE, etc.)
- Batch analysis with retries, JSON-only responses, and metrics (accuracy, precision, recall)
- Output: `semantic_firewall_logs.csv` and BLOCK/misclassification summaries

See `first assignment/semantic firewall prototype.ipynb`. Set `OPENAI_API_KEY` for real LLM; otherwise the mock runs locally.
