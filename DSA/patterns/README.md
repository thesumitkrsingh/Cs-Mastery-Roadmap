# 🧩 15 Must-Know Problem-Solving Patterns

> Learn these patterns → most interview problems become recognizable within seconds.

---

## Pattern 1 — Sliding Window

**When to use**: Subarray/substring problems with a condition on a contiguous range.

**Variants**: Fixed window, Variable window

**Key Problems**:
- Maximum sum subarray of size K
- Longest substring without repeating characters
- Minimum window substring
- Fruits into baskets

```
[a, b, c, d, e]
 |--window--|  →  slide right
```

---

## Pattern 2 — Two Pointers

**When to use**: Sorted arrays, pairs with a target sum, palindrome check.

**Key Problems**:
- Pair with target sum
- Remove duplicates from sorted array
- Container with most water
- 3Sum, 4Sum

---

## Pattern 3 — Fast & Slow Pointers (Floyd's)

**When to use**: Cycle detection in linked list or array, finding middle.

**Key Problems**:
- Linked List Cycle detection
- Find start of cycle
- Middle of Linked List
- Happy Number

---

## Pattern 4 — Merge Intervals

**When to use**: Overlapping intervals, scheduling, calendar problems.

**Key Problems**:
- Merge Intervals
- Insert Interval
- Meeting Rooms I & II
- Non-overlapping Intervals

**Template**:
```
Sort by start → compare end of prev with start of next
```

---

## Pattern 5 — Cyclic Sort

**When to use**: Array with numbers in range [1, n] — find missing/duplicate.

**Key Problems**:
- Missing Number
- Find all missing numbers
- Find the Duplicate Number
- Find all Duplicates

---

## Pattern 6 — In-place Reversal (Linked List)

**When to use**: Reverse a LL or sublist without extra space.

**Key Problems**:
- Reverse a Linked List
- Reverse a Sub-list
- Reverse every K-element sub-list

---

## Pattern 7 — Tree BFS (Level Order)

**When to use**: Level-by-level tree processing.

**Template**: Use a Queue.

**Key Problems**:
- Binary Tree Level Order Traversal
- Zigzag Level Order
- Minimum Depth of Binary Tree
- Right Side View

---

## Pattern 8 — Tree DFS

**When to use**: Path problems, depth-based problems.

**Template**: Recursion with pre/in/post-order.

**Key Problems**:
- Path Sum I, II
- Sum of Path Numbers
- Diameter of Binary Tree
- All Paths for a Sum

---

## Pattern 9 — Two Heaps

**When to use**: Finding median from a stream, problems needing both min and max simultaneously.

**Template**: Max-heap for lower half + Min-heap for upper half.

**Key Problems**:
- Find Median from Data Stream
- Sliding Window Median
- Maximize Capital

---

## Pattern 10 — Subsets / Combinations

**When to use**: Generate all subsets, permutations, combinations.

**Template**: BFS approach expanding results iteratively.

**Key Problems**:
- Subsets
- Subsets with Duplicates
- Permutations
- String Permutations (anagrams)
- Balanced Parentheses

---

## Pattern 11 — Modified Binary Search

**When to use**: Sorted or rotated array, finding boundary conditions.

**Key Problems**:
- Binary Search
- Search in Rotated Sorted Array
- Find smallest missing positive
- Find Peak Element
- Search in a nearly sorted array

---

## Pattern 12 — Top K Elements

**When to use**: Find K largest/smallest/most frequent.

**Template**: Use a Min-Heap of size K.

**Key Problems**:
- Kth Largest Element
- K Closest Points to Origin
- Top K Frequent Elements
- Sort Characters By Frequency

---

## Pattern 13 — K-way Merge

**When to use**: Merge K sorted arrays/lists.

**Template**: Min-Heap with one element from each list.

**Key Problems**:
- Merge K Sorted Lists
- Kth Smallest Number in M Sorted Lists
- Smallest Range Covering Elements from K Lists

---

## Pattern 14 — Monotonic Stack

**When to use**: Next greater/smaller element, span problems, histogram.

**Key Problems**:
- Next Greater Element
- Daily Temperatures
- Largest Rectangle in Histogram
- Trapping Rain Water

---

## Pattern 15 — Dynamic Programming Patterns

### 0/1 Knapsack
- 0/1 Knapsack, Subset Sum, Equal Partition
- Count of Subset Sum, Minimum Subset Difference

### Unbounded Knapsack
- Unbounded Knapsack, Rod Cutting, Coin Change

### LCS (Longest Common Subsequence)
- LCS, LCS of 3 strings, Maximum Sum Increasing Subsequence
- Shortest Common Supersequence, Edit Distance

### LIS (Longest Increasing Subsequence)
- LIS, Maximum Sum Increasing Subsequence, Box Stacking

### Matrix DP
- 0-1 Matrix, Unique Paths, Minimum Path Sum, Triangle

### DP on Strings
- Palindromic Substrings, Longest Palindromic Subsequence
- Minimum insertions to make palindrome

---

## 🗺️ Pattern Recognition Guide

| Problem hint | Pattern to try |
|---|---|
| "subarray" / "substring" with condition | Sliding Window |
| Sorted array + pair/triplet | Two Pointers |
| Linked List cycle / middle | Fast & Slow |
| Overlapping intervals | Merge Intervals |
| Missing/duplicate in [1,n] | Cyclic Sort |
| Reverse LL in-place | In-place Reversal |
| Level-wise tree | BFS + Queue |
| Tree path / depth | DFS recursion |
| Running median | Two Heaps |
| All combinations/subsets | Subsets BFS |
| Sorted array + boundary | Modified Binary Search |
| Top/bottom K items | Heap of size K |
| K sorted arrays/lists | K-way Merge |
| Next greater/smaller | Monotonic Stack |
| Optimization (max/min) + overlapping subproblems | DP |
