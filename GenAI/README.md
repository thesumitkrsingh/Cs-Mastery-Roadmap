# 🔷 Generative AI

> The 2026 fresher differentiator. Build RAG pipelines → get job offers.

---

## 🧠 Foundations

### What is GenAI?
- Traditional ML: learns patterns → predicts labels (cat/dog)
- GenAI: learns patterns → **generates new content** (text, images, code)
- LLMs (Large Language Models) are the core engine of most GenAI systems

### How LLMs Work (Conceptual)
1. Trained on massive text data (internet-scale)
2. Learn to predict: "given this text, what comes next?"
3. Emergent abilities appear at scale: reasoning, coding, summarization
4. **NOT** a database — it doesn't "look up" answers, it **generates** them

### Key Terms
| Term | Meaning |
|------|---------|
| **Token** | Basic unit of text (~0.75 words). "ChatGPT" = 2 tokens |
| **Context Window** | Max tokens model can process at once (e.g., 128K) |
| **Temperature** | Randomness (0 = deterministic, 1 = creative, >1 = chaotic) |
| **Top-P** | Sample from top P% probability mass |
| **System Prompt** | Instructions that shape model behavior |
| **Hallucination** | Model confidently states incorrect information |

---

## ✍️ Prompt Engineering

### Techniques
| Technique | Description | Example |
|-----------|------------|---------|
| **Zero-shot** | No examples given | "Translate this to French:" |
| **Few-shot** | Give 2-3 examples | Show format → model follows |
| **Chain-of-Thought (CoT)** | Ask model to reason step by step | "Think step by step..." |
| **Role prompting** | Assign a persona | "You are a senior Java developer..." |
| **Structured output** | Ask for JSON/XML | "Respond only in JSON..." |

### Best Practices
- Be specific and explicit — LLMs take instructions literally
- Provide context (who, what, format, constraints)
- Use delimiters (`"""`, `<tags>`) to separate instructions from content
- Iterate — prompt engineering is trial and error
- For complex tasks, break into smaller sub-prompts

---

## 🔢 Embeddings

### What Are They?
- Convert text → **dense numerical vectors** (e.g., 1536 dimensions)
- Similar meaning → similar vectors → small cosine distance
- `"king" - "man" + "woman" ≈ "queen"` (classic example)

### Why They Matter
- Power semantic search (not keyword matching)
- Core building block of RAG systems
- Enable clustering, classification, recommendation

### Similarity Metrics
- **Cosine Similarity**: Angle between vectors (most common)
- **Dot Product**: Magnitude + direction
- **Euclidean Distance**: Straight-line distance

### Tools
- OpenAI `text-embedding-3-small` / `text-embedding-ada-002`
- Hugging Face: `sentence-transformers/all-MiniLM-L6-v2` (free)
- Cohere Embed

---

## 🗃️ Vector Databases

| DB | Notes |
|----|-------|
| **ChromaDB** | Local, easy to set up, great for prototyping |
| **FAISS** | Facebook's library, in-memory, very fast |
| **Pinecone** | Managed cloud, production-ready |
| **Weaviate** | Open source, supports hybrid search |
| **Qdrant** | Rust-based, fast, good filtering |

**Operations**: `upsert` (add/update), `query` (similarity search), `delete`

---

## 🔁 RAG — Retrieval-Augmented Generation

> **Most important GenAI concept for your project roadmap.**

### Why RAG Exists
- LLMs have a knowledge cutoff → stale info
- LLMs hallucinate → unverifiable claims
- LLMs can't access private/internal documents
- **Solution**: Give LLM relevant context at query time

### RAG Pipeline

```
📄 Documents
     ↓
🔪 Chunking (split into pieces)
     ↓
🔢 Embedding (text → vectors)
     ↓
🗃️  Vector DB (store vectors)
     ↓
❓ User Query → Embed query
     ↓
🔍 Similarity Search → Top-K chunks retrieved
     ↓
📝 Prompt = Query + Retrieved Chunks
     ↓
🤖 LLM generates answer grounded in context
```

### Chunking Strategies
| Strategy | Description | Best for |
|----------|------------|---------|
| Fixed-size | Split every N characters | Simple, baseline |
| Recursive | Split on paragraphs → sentences → words | General purpose |
| Semantic | Split on meaning boundaries | Best quality |
| Sliding window | Overlapping chunks | Prevent context loss |

### Naive RAG vs Advanced RAG
| | Naive RAG | Advanced RAG |
|--|-----------|-------------|
| Query | As-is | Query expansion / HyDE |
| Retrieval | Simple similarity | Hybrid (vector + BM25) |
| Ranking | Top-K | Re-ranking (cross-encoder) |
| Context | Raw chunks | Summary + metadata |

### RAGAS — Evaluating RAG
- **Faithfulness**: Is answer grounded in retrieved context?
- **Answer Relevance**: Does answer address the question?
- **Context Precision**: Are retrieved chunks relevant?
- **Context Recall**: Were all relevant chunks retrieved?

---

## 🔌 LLM APIs & Tools

### OpenAI API
```python
from openai import OpenAI
client = OpenAI(api_key="...")

response = client.chat.completions.create(
    model="gpt-4o-mini",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Explain RAG in simple terms."}
    ]
)
print(response.choices[0].message.content)
```

### Anthropic API (Claude)
```python
import anthropic
client = anthropic.Anthropic(api_key="...")

message = client.messages.create(
    model="claude-sonnet-4-20250514",
    max_tokens=1024,
    messages=[{"role": "user", "content": "Explain RAG"}]
)
```

### LangChain
- **Chains**: Link LLM calls together
- **Agents**: LLM + tools (search, calculator, DB)
- **Memory**: Short-term (buffer) and long-term (vector store)
- **Document Loaders**: PDF, CSV, Notion, Web
- **Retrievers**: Interface over vector stores

```python
from langchain.chains import RetrievalQA
from langchain.vectorstores import Chroma

qa_chain = RetrievalQA.from_chain_type(
    llm=llm,
    retriever=vectorstore.as_retriever(search_kwargs={"k": 3})
)
result = qa_chain.invoke({"query": "What is the refund policy?"})
```

### Other Tools
| Tool | Purpose |
|------|---------|
| **LlamaIndex** | Data framework for LLM apps, great for RAG |
| **Hugging Face** | Model hub, free inference, Transformers library |
| **Ollama** | Run LLMs locally (Llama 3, Mistral, Phi-3) |
| **Streamlit** | Quick Python web UI for GenAI apps |
| **Gradio** | Demo interfaces for ML models |

---

## 🤖 Agents & Agentic Systems

### What is an Agent?
```
Agent = LLM + Tools + Memory + Planning
```
- LLM: reasoning engine
- Tools: search, calculator, code executor, API calls
- Memory: context of past actions
- Planning: break goal into steps

### ReAct Pattern (Reasoning + Acting)
```
Thought: I need to find the current stock price of NVDA
Action: web_search("NVDA stock price today")
Observation: NVDA is trading at $875
Thought: Now I can answer the question
Answer: NVDA is currently at $875
```

### Function Calling / Tool Use
- LLM decides WHEN to call a tool and WITH WHAT arguments
- Structured output → parse → execute → feed result back
- OpenAI `tools` parameter, Anthropic `tools` parameter

### Memory Types
| Type | Description | Implementation |
|------|------------|---------------|
| Short-term | Current conversation context | Message history in prompt |
| Long-term | Across sessions | Vector DB + retrieval |
| Episodic | Specific past events | Structured storage |
| Semantic | Facts and knowledge | RAG over knowledge base |

### Frameworks
- **LangChain Agents** — most popular, large ecosystem
- **LlamaIndex Workflows** — good for data pipelines
- **CrewAI** — multi-agent collaboration
- **AutoGen** (Microsoft) — multi-agent conversations

---

## 🎛️ Fine-tuning (Conceptual)

### Full Fine-tuning
- Update ALL model weights on new data
- Expensive, needs lots of GPU memory
- Risk: catastrophic forgetting

### Parameter-Efficient Fine-tuning
- **LoRA** (Low-Rank Adaptation): train small adapter matrices
- **QLoRA**: LoRA + quantization (4-bit) → fits on consumer GPU
- **Only update ~1% of parameters** but get most of the benefit

### RAG vs Fine-tuning Decision
| Use RAG when | Use Fine-tuning when |
|---|---|
| Private/dynamic documents | Specific tone/style/format |
| Knowledge cutoff issue | Domain-specific vocabulary |
| Need to cite sources | Task-specific behavior |
| Fast iteration needed | Fixed, stable knowledge |
| Low budget | Have labeled training data |

---

## 🛡️ Evaluation & Safety

### Hallucination
- **Cause**: LLMs optimize for plausible-sounding text, not truth
- **Types**: Factual errors, fabricated citations, contradictions
- **Mitigation**: RAG (ground in real docs), temperature reduction, self-consistency

### Guardrails
- Input guardrails: filter harmful/irrelevant queries
- Output guardrails: validate LLM response before showing user
- Tools: LlamaGuard, Guardrails AI, NVIDIA NeMo Guardrails

### Evaluation Metrics
- **BLEU**: n-gram overlap (machine translation)
- **ROUGE**: Recall-oriented (summarization)
- **RAGAS**: RAG-specific evaluation framework
- **Human eval**: Still gold standard for open-ended quality

---

## 🚀 Deployment

### Basic Stack
```
User → FastAPI endpoint → LLM API → Response
              ↕
         Vector DB (for RAG)
```

### Patterns
- Streaming responses (`stream=True`) — better UX
- Async endpoints — handle concurrent requests
- Caching — cache common queries (Redis)
- Rate limiting — control API costs
- Logging — track inputs/outputs for debugging

### Cost Optimization
| Strategy | Impact |
|----------|--------|
| Use smaller models (GPT-4o-mini vs GPT-4o) | 10-20x cheaper |
| Limit context window | Reduce token count |
| Cache frequent responses | Eliminate redundant API calls |
| Batch requests | Use Batch API (50% cheaper) |

---

## 🗺️ Your GenAI Learning Path

```
Week 1-2: Prompt Engineering + OpenAI API basics
Week 3-4: Embeddings + ChromaDB + FAISS
Week 5-6: Build RAG pipeline from scratch (Project 5)
Week 7-8: LangChain + LlamaIndex
Week 9-10: Agents + Tool use (Project 6)
Week 11+: Advanced RAG + Evaluation
```

---

## 📚 Resources

| Resource | Type | Link |
|----------|------|------|
| LangChain Docs | Documentation | langchain.com/docs |
| LlamaIndex Docs | Documentation | docs.llamaindex.ai |
| Hugging Face Course | Free Course | huggingface.co/learn |
| Fast.ai Practical Deep Learning | Course | fast.ai |
| Anthropic Cookbook | Examples | github.com/anthropics/anthropic-cookbook |
| OpenAI Cookbook | Examples | github.com/openai/openai-cookbook |
| RAGAS Docs | Evaluation | docs.ragas.io |
