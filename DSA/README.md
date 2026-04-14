# 🔷 DSA — Data Structures & Algorithms

> Goal: 1 problem/day · 80 problems · Strong enough for product company interviews

---

## 📦 Data Structures

### Arrays & Strings
- Traversal, Kadane's Algorithm, Prefix Sum
- Sliding Window, Two Pointers
- String manipulation, Anagram checks, Pattern matching

### Linked List
- Singly, Doubly, Circular
- Reversal, Cycle detection (Floyd's), Merge two sorted
- Fast & Slow pointer technique

### Stack & Queue
- Monotonic Stack, Min Stack
- Queue using Stacks, Deque
- Applications: Next Greater Element, Balanced Parentheses

### Hashing
- HashMap, HashSet internals
- Frequency counting, Group Anagrams
- Subarray sum equals K

### Trees
- Binary Tree traversals (In/Pre/Post/Level order)
- BST operations, Validation
- Height, Diameter, LCA, Path Sum
- AVL rotation (conceptual)

### Heap / Priority Queue
- Min-Heap, Max-Heap
- Heapify, Heap Sort
- K-th largest, Merge K sorted lists

### Trie
- Insert, Search, StartsWith
- Word Search, Autocomplete

### Graph
- Representation: Adjacency List vs Matrix
- BFS, DFS (iterative + recursive)
- Cycle detection (directed + undirected)
- Topological Sort (BFS/Kahn's + DFS)
- Shortest path: Dijkstra, Bellman-Ford, Floyd-Warshall
- MST: Prim's, Kruskal's
- Islands, Connected Components

### Advanced (Good to know)
- Segment Tree (range queries)
- Fenwick Tree / BIT
- Disjoint Set Union (DSU / Union-Find)

---

## ⚙️ Algorithms

### Sorting
| Algorithm | Time (avg) | Space | Stable? |
|-----------|-----------|-------|---------|
| Bubble Sort | O(n²) | O(1) | ✅ |
| Selection Sort | O(n²) | O(1) | ❌ |
| Insertion Sort | O(n²) | O(1) | ✅ |
| Merge Sort | O(n log n) | O(n) | ✅ |
| Quick Sort | O(n log n) | O(log n) | ❌ |
| Heap Sort | O(n log n) | O(1) | ❌ |
| Counting Sort | O(n+k) | O(k) | ✅ |
| Radix Sort | O(nk) | O(n+k) | ✅ |

### Searching
- Linear Search, Binary Search
- Binary Search on answer (monotonic functions)
- Search in rotated sorted array
- Find peak element

### Recursion & Backtracking
- Base case + recursive case thinking
- N-Queens, Sudoku Solver
- Subsets, Permutations, Combinations

### Greedy
- Activity Selection, Job Scheduling
- Fractional Knapsack
- Huffman Encoding (conceptual)

### Dynamic Programming
- Memoization (top-down) vs Tabulation (bottom-up)
- **Patterns**:
  - 0/1 Knapsack family
  - Unbounded Knapsack
  - LCS (Longest Common Subsequence)
  - LIS (Longest Increasing Subsequence)
  - Matrix DP (Grid paths)
  - DP on Trees
  - DP on Strings

### Bit Manipulation
- AND, OR, XOR, NOT, Left/Right Shift
- Check/Set/Clear/Toggle a bit
- Count set bits (Brian Kernighan)
- XOR tricks: Find single element, Missing number

---

## 📝 Problem Tracker

> Update status as you solve: ⬜ → 🔄 → ✅

| # | Problem | Topic | Difficulty | Status | Platform |
|---|---------|-------|-----------|--------|----------|
| 1 | Two Sum | Arrays | Easy | ⬜ | LeetCode |
| 2 | Best Time to Buy Stock | Arrays | Easy | ⬜ | LeetCode |
| 3 | Contains Duplicate | Hashing | Easy | ⬜ | LeetCode |
| 4 | Valid Anagram | Strings | Easy | ⬜ | LeetCode |
| 5 | Reverse Linked List | LL | Easy | ⬜ | LeetCode |
| 6 | Merge Two Sorted Lists | LL | Easy | ⬜ | LeetCode |
| 7 | Valid Parentheses | Stack | Easy | ⬜ | LeetCode |
| 8 | Binary Search | Searching | Easy | ⬜ | LeetCode |
| 9 | Maximum Subarray (Kadane's) | Arrays/DP | Medium | ⬜ | LeetCode |
| 10 | Longest Substring Without Repeat | Sliding Window | Medium | ⬜ | LeetCode |
| ... | *(add 70 more)* | | | | |

---

## 💡 Tips

- Always ask: **Can I do better than O(n²)?** Think hash map.
- For tree problems: **Think recursion first**, then BFS.
- For graph problems: **Draw it out**, identify if directed/undirected.
- DP: **Define state clearly** before writing transitions.
- Don't memorize solutions — **understand the pattern**.
