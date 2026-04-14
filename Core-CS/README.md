# 🔷 Core CS Subjects

> The theory that interviewers test across DBMS · OS · CN · OOP

---

## 🗄️ DBMS

### Fundamentals
- **Data Model**: ER Diagrams → Entities, Attributes, Relationships
- **Keys**: Primary, Foreign, Candidate, Super, Composite
- **Normalization**:
  - 1NF → No repeating groups, atomic values
  - 2NF → No partial dependency
  - 3NF → No transitive dependency
  - BCNF → Every determinant is a candidate key
- **Denormalization**: Trade redundancy for read performance

### SQL

**Joins**
```sql
INNER JOIN   -- matching rows in both
LEFT JOIN    -- all from left + match from right
RIGHT JOIN   -- all from right + match from left
FULL JOIN    -- all from both
CROSS JOIN   -- cartesian product
SELF JOIN    -- table joined with itself
```

**Window Functions**
```sql
ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC)
RANK(), DENSE_RANK(), NTILE(n)
LAG(), LEAD()
SUM() OVER (), AVG() OVER ()
```

**Subqueries**: Correlated vs Non-correlated

**Indexes**
- B+ Tree Index (default), Hash Index
- Clustered vs Non-clustered
- When NOT to index: small tables, frequently updated columns

### Transactions & ACID
| Property | Meaning |
|----------|---------|
| **Atomicity** | All or nothing |
| **Consistency** | DB goes from one valid state to another |
| **Isolation** | Concurrent transactions don't interfere |
| **Durability** | Committed data persists crashes |

**Isolation Levels** (weakest → strongest):
1. Read Uncommitted → dirty reads possible
2. Read Committed → no dirty reads
3. Repeatable Read → no non-repeatable reads
4. Serializable → full isolation

**Problems**: Dirty Read, Non-repeatable Read, Phantom Read

### Concurrency Control
- Locks: Shared (S) lock, Exclusive (X) lock
- Deadlock: Hold & wait, circular wait
- MVCC (Multi-Version Concurrency Control)

---

## 💻 Operating Systems

### Processes & Threads
- Process = program in execution (own memory space)
- Thread = lightweight process (shared memory)
- Process vs Thread: creation cost, communication, isolation
- **Context Switch**: save/restore CPU state

### CPU Scheduling
| Algorithm | Type | Starvation? |
|-----------|------|------------|
| FCFS | Non-preemptive | No |
| SJF | Non-preemptive | Yes |
| SRTF | Preemptive | Yes |
| Round Robin | Preemptive | No |
| Priority | Both | Yes |
| Multilevel Queue | - | Yes |

**Metrics**: Turnaround Time, Waiting Time, Response Time, CPU Utilization

### Deadlock
**4 Conditions** (all must hold):
1. Mutual Exclusion
2. Hold and Wait
3. No Preemption
4. Circular Wait

**Handling**:
- Prevention: eliminate one condition
- Avoidance: Banker's Algorithm
- Detection: Resource Allocation Graph
- Recovery: kill process / preempt resource

### Memory Management
- **Paging**: Fixed-size pages, internal fragmentation
- **Segmentation**: Variable-size, external fragmentation
- **Virtual Memory**: Use disk as extended RAM
- **Page Replacement**: FIFO, LRU, Optimal, Clock
- **Thrashing**: Too many page faults → CPU busy just swapping

### Synchronization
- **Race Condition**: Output depends on order of execution
- **Critical Section**: Code that accesses shared resource
- **Mutex**: Binary lock (0 or 1)
- **Semaphore**: Counter-based (counting semaphore)
- **Deadlock vs Starvation vs Livelock**

### Java Relevance
- Java `synchronized`, `volatile`, `wait()`/`notify()`
- `java.util.concurrent` package
- Thread states: NEW → RUNNABLE → BLOCKED → WAITING → TERMINATED

---

## 🌐 Computer Networks

### OSI Model (All 7 Layers)
| Layer | Name | Protocol/Device |
|-------|------|----------------|
| 7 | Application | HTTP, FTP, DNS, SMTP |
| 6 | Presentation | SSL/TLS, JPEG, ASCII |
| 5 | Session | NetBIOS, RPC |
| 4 | Transport | TCP, UDP |
| 3 | Network | IP, ICMP, Router |
| 2 | Data Link | MAC, Ethernet, Switch |
| 1 | Physical | Cables, Hubs |

### TCP vs UDP
| | TCP | UDP |
|---|-----|-----|
| Connection | Connection-oriented | Connectionless |
| Reliability | Guaranteed delivery | No guarantee |
| Order | In-order | Not guaranteed |
| Speed | Slower | Faster |
| Use case | HTTP, Email, File transfer | Video, DNS, Gaming |

### HTTP/HTTPS
- HTTP Methods: GET, POST, PUT, PATCH, DELETE
- Status Codes: 2xx (success), 3xx (redirect), 4xx (client error), 5xx (server error)
- HTTP/1.1 vs HTTP/2: multiplexing, header compression
- HTTPS = HTTP + TLS (SSL handshake)

### DNS
- Domain → IP resolution
- Hierarchy: Root → TLD → Authoritative
- Types: A, AAAA, CNAME, MX, TXT records

### IP Addressing
- IPv4 (32-bit), IPv6 (128-bit)
- Classes A, B, C, D, E
- Subnetting: CIDR notation (/24, /16)
- Private IPs: 10.x, 172.16.x, 192.168.x
- NAT: map private → public IP

### SSL/TLS Handshake
1. Client Hello (supported ciphers)
2. Server Hello + Certificate
3. Client verifies certificate
4. Key exchange (symmetric key)
5. Encrypted communication begins

---

## 🧱 OOP (Java-focused)

### 4 Pillars

**Encapsulation**
```java
private String name;  // hide data
public String getName() { return name; }  // controlled access
```

**Abstraction**
```java
abstract class Shape { abstract double area(); }
interface Drawable { void draw(); }
```

**Inheritance**
```java
class Dog extends Animal { ... }
// Java: single class inheritance, multiple interface implementation
```

**Polymorphism**
```java
// Compile-time: method overloading (same name, diff params)
// Runtime: method overriding (@Override)
Animal a = new Dog();  // reference type vs object type
a.sound();  // Dog's sound() called → runtime polymorphism
```

### Abstract Class vs Interface
| | Abstract Class | Interface |
|--|--------------|-----------|
| Methods | Abstract + concrete | Abstract (default in Java 8+) |
| Variables | Any | public static final |
| Inheritance | Single | Multiple |
| Constructor | Yes | No |
| Use when | IS-A + shared code | CAN-DO contract |

### Java-Specific
- `static` — class-level, shared across instances
- `final` — constant variable / no override / no subclass
- `this` — current object reference
- `super` — parent class reference
- Access modifiers: `private < default < protected < public`
- `==` vs `.equals()`: reference vs value comparison

### SOLID in Java
```java
// S — One class, one job
class EmailSender { void send() {} }
class SMSSender { void send() {} }

// O — Extend, don't modify
interface Discount { double apply(double price); }
class FestivalDiscount implements Discount { ... }

// L — Child can replace parent
Animal a = new Dog(); // works correctly

// I — Split interfaces
interface Flyable { void fly(); }
interface Swimmable { void swim(); }

// D — Depend on interface
class OrderService {
    PaymentGateway gateway; // interface, not concrete class
}
```

---

## 🎯 Quick Interview Revision Checklist

- [ ] Explain ACID with a bank transfer example
- [ ] Difference between clustered and non-clustered index
- [ ] Write SQL: Find 2nd highest salary
- [ ] Explain deadlock with example + prevention
- [ ] Virtual memory vs RAM — what happens on page fault?
- [ ] TCP handshake (3-way) — SYN, SYN-ACK, ACK
- [ ] Runtime vs compile-time polymorphism with code
- [ ] Abstract class vs Interface — when to use which?
- [ ] What is SOLID? Give one real example each.
