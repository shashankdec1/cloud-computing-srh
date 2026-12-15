# Workshop 13 - AI Foundations

## AI architecture patterns

| Pattern | Application | GCP service |
|---|---|---|
| Model on a row | Shipment delay prediction | BigQuery ML |
| Embeddings | Semantic document search | Vertex AI |
| RAG | Evidence-grounded freight Q&A | Vertex AI and Vector Search |
| Agents | Shipment and carrier analytics | Vertex AI and Cloud Run |

## Proposed Freight Intelligence Agent

Provide natural-language access to authorized
shipment information and carrier reliability.

Use Vertex AI for language understanding and
tool selection.

Use predefined read-only BigQuery tools for
structured shipment analytics.

Use retrieval for approved freight documents.

MCP may be considered as a standardized tool
integration interface in a future implementation.

## Security controls

- Authenticate every customer.
- Enforce tenant authorization outside the model.
- Restrict tools to approved read-only operations.
- Exclude confidential launch information.
- Prevent arbitrary SQL execution.
- Protect against prompt injection.
- Apply request limits and query budgets.
- Audit tool execution without exposing secrets.

## Evaluation

- Factual answer accuracy.
- Evidence grounding.
- Retrieval relevance.
- Tool execution correctness.
- Cross-tenant isolation.
- Prompt injection resistance.
- Response latency.
- Cost per request.

Abstain when reliable evidence is unavailable.

## Cost drivers

- Model input and output tokens.
- Embedding generation.
- Vector storage and retrieval.
- BigQuery query processing.
- Cloud Run execution.
- Monitoring and logging.

## AI-assisted development

Coding agents can assist with documentation,
Terraform, testing and implementation.

Engineers remain responsible for reviewing
generated code, validating results and approving
production changes.

## Decision

Defer AI deployment until the mandatory V2
requirements and production budgets are validated.

The AI extension is optional and is excluded
from the current $1100 monthly target.

No AI resources were deployed in this workshop.
