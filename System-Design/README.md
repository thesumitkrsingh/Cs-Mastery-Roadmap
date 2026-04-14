# 🔷 System Design

> Two tracks: **LLD** (freshers must nail this) + **HLD** (awareness level for now)

---

## 📐 Low-Level Design (LLD)

### OOP + SOLID Principles

**4 Pillars of OOP**
- **Encapsulation** — bundle data + methods, restrict direct access
- **Abstraction** — hide implementation, expose interface
- **Inheritance** — reuse code via parent-child hierarchy
- **Polymorphism** — one interface, multiple implementations

**SOLID**
| Letter | Principle | Meaning |
|--------|-----------|---------|
| S | Single Responsibility | A class does ONE thing |
| O | Open/Closed | Open for extension, closed for modification |
| L | Liskov Substitution | Subclass can replace superclass |
| I | Interface Segregation | Many small interfaces > one big interface |
| D | Dependency Inversion | Depend on abstractions, not concretions |

---

### Design Patterns

#### Creational (object creation)
| Pattern | Use when |
|---------|---------|
| **Singleton** | Only ONE instance (DB connection, Config) |
| **Factory Method** | Create objects without specifying exact class |
| **Abstract Factory** | Families of related objects |
| **Builder** | Complex object step-by-step construction |
| **Prototype** | Clone existing objects |

#### Structural (class/object composition)
| Pattern | Use when |
|---------|---------|
| **Adapter** | Make incompatible interfaces work together |
| **Decorator** | Add behavior without changing class |
| **Proxy** | Control access to an object |
| **Facade** | Simplified interface to complex subsystem |
| **Composite** | Tree-like structures (file system) |

#### Behavioral (communication between objects)
| Pattern | Use when |
|---------|---------|
| **Observer** | Notify multiple objects on state change |
| **Strategy** | Swap algorithms at runtime |
| **Command** | Encapsulate requests as objects |
| **Iterator** | Traverse collection without exposing internals |
| **Template Method** | Skeleton algorithm, subclasses fill steps |

---

### LLD Practice Problems

| Problem | Patterns Used | Difficulty |
|---------|--------------|-----------|
| **Parking Lot** ✅ | Singleton, Factory, Strategy | Medium |
| Library Management System | Factory, Observer | Medium |
| Hotel Booking System | Builder, Strategy, Observer | Medium |
| Chess Game | Factory, Observer, State | Hard |
| Elevator System | State, Strategy | Hard |
| ATM System | State, Singleton | Medium |
| Food Delivery (Zomato-lite) | Strategy, Observer, Factory | Hard |

---

## 🏗️ High-Level Design (HLD)

### Core Concepts

**Scalability**
- Vertical Scaling (bigger machine) vs Horizontal Scaling (more machines)
- Load Balancer (Round Robin, Least Connections, IP Hash)
- API Gateway (rate limiting, auth, routing)

**Data**
- SQL vs NoSQL: when to use what
  - SQL → ACID, structured, joins → banking, inventory
  - NoSQL → flexible schema, scale → social feeds, caching
- Database Sharding (horizontal partitioning)
- Replication (primary-replica)
- Indexing (B+ Tree, Hash Index)

**Caching**
- Why: reduce DB load, faster responses
- Where: Client → CDN → API → Cache → DB
- Strategies: Cache-aside, Write-through, Write-behind
- Tools: Redis, Memcached
- Eviction: LRU, LFU, TTL

**Distributed Systems**
- CAP Theorem: Consistency, Availability, Partition Tolerance (pick 2)
- Eventual Consistency vs Strong Consistency
- Message Queues: Kafka (high throughput), RabbitMQ (task queues)
- Rate Limiting: Token bucket, Leaky bucket
- Idempotency (safe retries)

**Networking**
- DNS, CDN (static assets at edge)
- HTTP/2, WebSockets (real-time)
- REST vs gRPC (internal microservices)

---

### HLD Practice Problems

| System | Key Concepts | Priority |
|--------|-------------|---------|
| URL Shortener | Hashing, DB, Caching | 🔥 Start here |
| Rate Limiter | Token bucket, Redis | 🔥 |
| Twitter Feed | Fan-out, Caching, NoSQL | ✅ |
| WhatsApp | WebSockets, Message Queue | ✅ |
| Netflix | CDN, Encoding, Microservices | 📌 |
| Uber | Geo-indexing, Real-time, Matching | 📌 |
| Google Search | Crawling, Indexing, Ranking | 🕐 |

---

## 📚 Resources

- [Refactoring Guru](https://refactoring.guru/design-patterns) — Best Design Patterns resource
- [System Design Primer](https://github.com/donnemartin/system-design-primer)
- [ByteByteGo](https://bytebytego.com) — HLD visuals
- Gaurav Sen YouTube — HLD concepts
