# 🧠 CS Mastery Roadmap — Java Full Stack + SDE Interview Prep

> A structured, opinionated guide covering **DSA · Problem-Solving Patterns · System Design · Core CS · Generative AI** — built for developers targeting SDE roles in 2025–26.

[![DSA](https://img.shields.io/badge/DSA-80%20Problems-blue?style=flat-square)](./DSA)
[![System Design](https://img.shields.io/badge/System%20Design-LLD%20%2B%20HLD-green?style=flat-square)](./System-Design)
[![GenAI](https://img.shields.io/badge/GenAI-RAG%20%2B%20Agents-orange?style=flat-square)](./GenAI)
[![Core CS](https://img.shields.io/badge/Core%20CS-DBMS%20%7C%20OS%20%7C%20CN%20%7C%20OOP-purple?style=flat-square)](./Core-CS)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](./LICENSE)

---

## 📌 Why This Repo?

Most interview prep resources are either too broad or too shallow. This repo is built around a **single goal**: land a Java Full Stack / SDE role at a product company by being strong in all 5 pillars that actually get tested.

---

## 🗂️ Repo Structure

```
cs-mastery-roadmap/
│
├── DSA/                    # Data Structures & Algorithms
│   ├── arrays-strings/
│   ├── linked-list/
│   ├── trees-graphs/
│   ├── dp/
│   └── patterns/           # 15 must-know problem patterns
│
├── System-Design/
│   ├── LLD/                # Low-Level Design + Design Patterns
│   └── HLD/                # High-Level Design (scalability, architecture)
│
├── Core-CS/
│   ├── DBMS/
│   ├── OS/
│   ├── CN/
│   └── OOP/
│
└── GenAI/
    ├── RAG/                # Retrieval-Augmented Generation
    ├── LLM-APIs/
    ├── Agents/
    └── Embeddings/
```

---

## 🔷 Pillar 1 — DSA

> **Target**: 1 problem/day · 80 problems total

### Data Structures
| Topic | Status |
|-------|--------|
| Arrays & Strings | ⬜ |
| Linked List | ⬜ |
| Stack & Queue | ⬜ |
| Hashing | ⬜ |
| Trees (BT, BST) | ⬜ |
| Heap / Priority Queue | ⬜ |
| Trie | ⬜ |
| Graphs | ⬜ |
| Segment Tree / Fenwick | ⬜ |
| Disjoint Set Union (DSU) | ⬜ |

### Algorithms
| Topic | Status |
|-------|--------|
| Sorting (all variants) | ⬜ |
| Binary Search + variants | ⬜ |
| Recursion & Backtracking | ⬜ |
| Divide & Conquer | ⬜ |
| Greedy | ⬜ |
| Dynamic Programming | ⬜ |
| Graph Algorithms (BFS/DFS/Dijkstra/Topo) | ⬜ |
| Bit Manipulation | ⬜ |

📁 See [`DSA/`](./DSA/README.md) for problem lists and notes.

---

## 🔷 Pillar 2 — Problem-Solving Patterns

> The **meta-layer** on top of DSA. Learn these 15 patterns and most problems become recognizable.

| # | Pattern | Key Problems |
|---|---------|-------------|
| 1 | Sliding Window | Max sum subarray, Longest substring without repeat |
| 2 | Two Pointers | Pair sum, Container with most water |
| 3 | Fast & Slow Pointers | Cycle detection, Middle of LL |
| 4 | Merge Intervals | Meeting rooms, Insert interval |
| 5 | Cyclic Sort | Missing number, Duplicate finder |
| 6 | In-place Reversal (LL) | Reverse sublist, K-group reversal |
| 7 | Tree BFS | Level order traversal, Zigzag |
| 8 | Tree DFS | Path sum, Diameter of tree |
| 9 | Two Heaps | Median of data stream |
| 10 | Subsets | Power set, Permutations |
| 11 | Modified Binary Search | Rotated array, Peak element |
| 12 | Top K Elements | K largest, K closest points |
| 13 | K-way Merge | Merge K sorted lists |
| 14 | Monotonic Stack | Next greater element, Histogram |
| 15 | DP Patterns | 0/1 Knapsack, LCS, LIS, Palindromes |

📁 See [`DSA/patterns/`](./DSA/patterns/README.md) for pattern-wise problem sets.

---

## 🔷 Pillar 3 — System Design

### Low-Level Design (LLD) ← Priority for freshers
- OOP Principles + SOLID
- Design Patterns: Singleton, Factory, Builder, Observer, Strategy, Decorator, Proxy, Adapter
- UML / Class Diagrams basics
- **Practice Problems**: Parking Lot, Library System, Hotel Booking, Chess, Elevator

### High-Level Design (HLD)
- Monolith vs Microservices · Load Balancer · API Gateway
- CAP Theorem · SQL vs NoSQL
- Caching (Redis) · CDN · Message Queues (Kafka)
- Database Sharding · Replication · Indexing
- Rate Limiting · Idempotency
- **Practice Problems**: URL Shortener, Twitter, WhatsApp, Netflix, Uber

📁 See [`System-Design/`](./System-Design/README.md)

---

## 🔷 Pillar 4 — Core CS Subjects

| Subject | Key Topics |
|---------|-----------|
| **DBMS** | ER Diagrams, Normalization, SQL Joins, ACID, Indexing, Transactions |
| **OS** | Processes/Threads, CPU Scheduling, Deadlock, Memory Management, Semaphores |
| **CN** | OSI Model, TCP/UDP, HTTP/HTTPS, DNS, IP Addressing, SSL/TLS |
| **OOP** | 4 Pillars, Overloading vs Overriding, Abstract vs Interface, SOLID |

📁 See [`Core-CS/`](./Core-CS/README.md)

---

## 🔷 Pillar 5 — Generative AI

> **2026's biggest fresher differentiator.** RAG + LLM APIs = job-ready.

### Topics
| Area | Topics |
|------|--------|
| **Foundations** | LLMs, Tokens, Context Window, Prompt Engineering (Zero-shot, Few-shot, CoT) |
| **Embeddings** | What they are, Cosine similarity, Vector DBs (ChromaDB, FAISS, Pinecone) |
| **RAG Pipeline** | Ingestion → Chunking → Embedding → Retrieval → Generation |
| **LLM APIs** | OpenAI API, Anthropic API, LangChain, LlamaIndex, Hugging Face |
| **Agents** | ReAct pattern, Tool use / Function calling, Memory types |
| **Fine-tuning** | LoRA/QLoRA (conceptual), RAG vs Fine-tune decision |
| **Evaluation** | Hallucination, RAGAS, BLEU/ROUGE, Guardrails |
| **Deployment** | FastAPI + LLM, Streaming, Latency vs cost tradeoffs |

📁 See [`GenAI/`](./GenAI/README.md)

---

## 🎯 Priority Matrix (for August 2026 target)

| Priority | Topic | Reason |
|----------|-------|--------|
| 🔥 Must | DSA Patterns + Arrays/Strings/Trees/DP | Every interview |
| 🔥 Must | LLD + Design Patterns | Directly maps to projects |
| 🔥 Must | RAG pipeline end-to-end | Project 5 in roadmap |
| 🔥 Must | LLM APIs (OpenAI/Anthropic) | Project 3 (HealthCare+AI) |
| ✅ High | DBMS + SQL | JDBC/SQL in tech stack |
| ✅ High | OOP (Java-focused) | Already strong, reinforce |
| ✅ High | Prompt Engineering | Everywhere, easy to learn |
| 📌 Medium | OS (Threading/Deadlock) | Java Multithreading synergy |
| 📌 Medium | Vector DBs (ChromaDB/FAISS) | Core to RAG project |
| 📌 Medium | Agents + Tool use | Project 6 (Mental Health Platform) |
| 🕐 Later | HLD (deep) | More relevant post 1–2 yrs exp |
| 🕐 Later | Transformer math | Not needed for dev roles |

---

## 🚀 6-Project Development Roadmap

Projects that directly apply concepts from this repo:

| # | Project | Key CS Concepts Applied |
|---|---------|------------------------|
| 1 | Parking System | LLD, OOP, Design Patterns |
| 2 | Garage Management System | LLD, DBMS, SQL |
| 3 | HealthCare + AI | LLM APIs, REST, Microservices |
| 4 | DataCenter Monitor | OS concepts, Metrics, HLD basics |
| 5 | RAG Document Search | RAG pipeline, Vector DB, Embeddings |
| 6 | Mental Health Platform | Agents, Full Stack, System Design |

---

## 📚 Recommended Resources

### DSA
- [Striver's A2Z DSA Sheet](https://takeuforward.org/strivers-a2z-dsa-course/strivers-a2z-dsa-course-sheet-2/)
- [NeetCode 150](https://neetcode.io/practice)
- [Coding Interview University](https://github.com/jwasham/coding-interview-university)

### System Design
- [System Design Primer](https://github.com/donnemartin/system-design-primer)
- [Refactoring Guru — Design Patterns](https://refactoring.guru/design-patterns)

### GenAI
- [LangChain Docs](https://python.langchain.com/docs/)
- [Hugging Face Course](https://huggingface.co/learn)
- [LlamaIndex Docs](https://docs.llamaindex.ai/)

### Core CS
- [Gate Smashers (YouTube)](https://www.youtube.com/@GateSmashers) — DBMS, OS, CN
- [Kunal Kushwaha OOP Playlist](https://www.youtube.com/watch?v=BSVKUk58K6U)

---

## 🤝 Contributing

Found an error or want to add a resource? PRs are welcome!

1. Fork the repo
2. Create your branch: `git checkout -b feature/add-topic`
3. Commit changes: `git commit -m 'Add: topic notes'`
4. Push: `git push origin feature/add-topic`
5. Open a Pull Request

---

## 📄 License

MIT License — free to use, share, and build upon.

---

<p align="center">Built with 💻 by <a href="https://github.com/thesumitkrsingh">@thesumitkrsingh</a> · Star ⭐ if this helps you!</p>
