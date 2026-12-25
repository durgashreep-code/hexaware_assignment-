"""Day 2 Set 2: Insurance Claims Processing."""
from collections import deque


class Node:
    def __init__(self, value):
        self.value, self.left, self.right = value, None, None


def insert(root, value):
    if root is None:
        return Node(value)
    if value < root.value:
        root.left = insert(root.left, value)
    elif value > root.value:
        root.right = insert(root.right, value)
    return root


def search(root, value):
    if root is None or root.value == value:
        return root is not None
    return search(root.left if value < root.value else root.right, value)


def inorder(node):
    return inorder(node.left) + [node.value] + inorder(node.right) if node else []


def preorder(node):
    return [node.value] + preorder(node.left) + preorder(node.right) if node else []


def postorder(node):
    return postorder(node.left) + postorder(node.right) + [node.value] if node else []


def normalise(text):
    return "".join(text.lower().split())


def find_duplicate_claims(claims):
    seen, duplicates = set(), []
    for claim in claims:
        key = (normalise(claim["policy"]), claim["incident_date"])
        if key in seen:
            duplicates.append(claim)
        else:
            seen.add(key)
    return duplicates


def shortest_path(graph, start, target):
    if start not in graph or target not in graph:
        return []
    queue = deque([(start, [start])])
    visited = {start}
    while queue:
        node, path = queue.popleft()
        if node == target:
            return path
        for nxt in graph.get(node, []):
            if nxt not in visited:
                visited.add(nxt)
                queue.append((nxt, path + [nxt]))
    return []


def contains_cycle(graph):
    visited, active = set(), set()
    def dfs(node):
        visited.add(node)
        active.add(node)
        for nxt in graph.get(node, []):
            if nxt in active:
                return True
            if nxt not in visited and dfs(nxt):
                return True
        active.remove(node)
        return False
    return any(node not in visited and dfs(node) for node in graph)


def longest_high_claim_run(counts, threshold=100):
    best = current = 0
    for count in counts:
        if count > threshold:
            current += 1
            best = max(best, current)
        else:
            current = 0
    return best


def merge_sorted(first, second):
    i = j = 0
    merged = []
    while i < len(first) and j < len(second):
        if first[i] <= second[j]:
            merged.append(first[i]); i += 1
        else:
            merged.append(second[j]); j += 1
    return merged + first[i:] + second[j:]


def main():
    root = None
    for claim_id in [105, 102, 109, 101, 104, 107, 112]:
        root = insert(root, claim_id)
    print("Search claim 104:", search(root, 104))
    print("Inorder (sorted):", inorder(root))
    print("Preorder:", preorder(root))
    print("Postorder:", postorder(root))
    print("Empty BST search:", search(None, 100))

    claims = [
        {"policy": "POL 123", "incident_date": "2026-12-01"},
        {"policy": "pol123", "incident_date": "2026-12-01"},
        {"policy": "POL 456", "incident_date": "2026-12-02"},
        {"policy": "Pol 456", "incident_date": "2026-12-03"}
    ]
    print("Duplicate claims:", find_duplicate_claims(claims))
    print("Empty duplicate input:", find_duplicate_claims([]))

    stages = {"registration": ["assessment"],
              "assessment": ["surveyor", "settlement"],
              "surveyor": ["settlement"], "settlement": []}
    print("Shortest approval path:",
          shortest_path(stages, "registration", "settlement"))
    loop_graph = {"registration": ["assessment"],
                  "assessment": ["surveyor"],
                  "surveyor": ["assessment"]}
    print("Approval loop detected:", contains_cycle(loop_graph))

    daily_claims = [80, 120, 135, 150, 90, 110, 125, 130, 140, 70]
    print("Longest consecutive run above 100:",
          longest_high_claim_run(daily_claims))
    print("Merge regional claims:", merge_sorted([101, 104, 109], [102, 105, 110]))
    print("Merge with empty list:", merge_sorted([], [102, 105]))


if __name__ == "__main__":
    main()
