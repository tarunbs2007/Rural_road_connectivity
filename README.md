# Rural Road Connectivity

A network of 8 villages (V0–V7) modelled as an undirected graph in C, comparing an **adjacency matrix** with an **adjacency list**.

Activity Based Assessment, Data Structures and Applications (BCSPCC313), Module 5.
Dept. of Information Science and Engineering, Bapuji Institute of Engineering and Technology, Davangere (2026-2027).

## Problem

Roads: V0-V1, V0-V2, V1-V3, V2-V3, V3-V4, V5-V6. V7 is isolated.

![Road network graph](docs/images/graph.png)

## Build and run

```bash
make run
```

Or without make:

```bash
gcc src/rural_roads.c -o rural_roads
./rural_roads
```

Sample output: [output/sample_output.txt](output/sample_output.txt)

## Results

| Village | V0 | V1 | V2 | V3 | V4 | V5 | V6 | V7 |
|---|---|---|---|---|---|---|---|---|
| Degree | 2 | 2 | 2 | 3 | 1 | 1 | 1 | 0 |

V3 is the main junction and V7 needs a new road.

## Memory for 2,000 villages and 5,000 roads

Assuming 4-byte integers and 4-byte pointers:

| Representation | Space | Memory |
|---|---|---|
| Adjacency matrix | O(V²) | 16,000,000 bytes |
| Adjacency list | O(V + E) | 88,000 bytes |

The list uses about 182 times less memory, so it is recommended for sparse road networks. On a typical 64-bit system (8-byte pointers, 16-byte nodes), the list needs about 176,000 bytes of requested memory, still about 91 times less. Allocator overhead is not included.

## SDG 11

Efficient storage supports low-cost, scalable planning of rural connectivity and helps identify isolated villages.

## Team

Tarun B S, Tejaswini B S, Uzma Kounain, Vijayalakshmi J, Vinay Mallappa Doddannavar, Yogitha B R

Guide: Prof. Sushma C, Assistant Professor, Dept. of IS&E

Full report: [docs/DSreport.pdf](docs/DSreport.pdf)
