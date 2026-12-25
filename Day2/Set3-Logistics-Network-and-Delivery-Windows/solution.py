"""Day 2 Set 3: Logistics Network and Delivery Windows."""
from collections import deque
import re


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


def height(node):
    if node is None:
        return -1
    return 1 + max(height(node.left), height(node.right))


def bst_search(node, value):
    while node:
        if node.value == value:
            return True
        node = node.left if value < node.value else node.right
    return False


def repeated_hub_scans(scans):
    seen, duplicates = set(), []
    for tracking, hub in scans:
        key = (tracking, hub)
        if key in seen:
            duplicates.append(key)
        else:
            seen.add(key)
    return duplicates


def shortest_route(graph, start, target):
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


def reachable_dfs(graph, start):
    visited, order = set(), []
    def visit(node):
        visited.add(node)
        order.append(node)
        for nxt in graph.get(node, []):
            if nxt not in visited:
                visit(nxt)
    if start in graph:
        visit(start)
    return order


def best_four_hour_window(counts):
    width = 4
    if len(counts) < width:
        return None
    total = sum(counts[:width])
    best_total, best_start = total, 0
    for i in range(width, len(counts)):
        total += counts[i] - counts[i - width]
        if total > best_total:
            best_total, best_start = total, i - width + 1
    return best_start, best_start + width - 1, best_total / width


def is_route_palindrome(route):
    cleaned = [re.sub(r"[^a-z0-9]", "", code.lower()) for code in route]
    cleaned = [code for code in cleaned if code]
    left, right = 0, len(cleaned) - 1
    while left < right:
        if cleaned[left] != cleaned[right]:
            return False
        left += 1
        right -= 1
    return True


def main():
    balanced_order = ["H50", "H30", "H70", "H20", "H40", "H60", "H80"]
    root = None
    for hub in balanced_order:
        root = insert(root, hub)
    sorted_root = None
    for hub in sorted(balanced_order):
        sorted_root = insert(sorted_root, hub)
    print("BST search H60:", bst_search(root, "H60"))
    print("Height for chosen insertion order:", height(root))
    print("Height for sorted insertion:", height(sorted_root))
    print("Sorted insertion creates a skewed tree with slower O(n) operations.")

    tracking_lookup = {"TRK1001": "Parcel-A", "TRK1002": "Parcel-B",
                       "TRK1003": "Parcel-C"}
    scans = [("TRK1001", "H01"), ("TRK1002", "H02"),
             ("TRK1001", "H01"), ("TRK1001", "H03")]
    print("Tracking lookup:", tracking_lookup.get("TRK1001"))
    print("Repeated scans at same hub:", repeated_hub_scans(scans))

    graph = {
        "H01": ["H02", "H03"], "H02": ["H04", "H05"],
        "H03": ["H05", "H06"], "H04": ["H07"],
        "H05": ["H07", "H08"], "H06": ["H08"],
        "H07": ["H09"], "H08": ["H09", "H10"],
        "H09": ["H10"], "H10": []
    }
    print("Fewest-hop route H01 to H10:", shortest_route(graph, "H01", "H10"))
    print("Hubs reachable from H01:", reachable_dfs(graph, "H01"))

    hourly_parcels = [20, 25, 30, 45, 60, 55, 50, 35, 30, 28, 24, 22]
    start, end, average = best_four_hour_window(hourly_parcels)
    print(f"Highest average 4-hour window: hours {start}-{end}, average={average:.2f}")
    print("Route [A1, B2, b2, a1] palindrome:",
          is_route_palindrome(["A1", "B2", "b2", "a1"]))
    print("Route [A1, B2, C3] palindrome:",
          is_route_palindrome(["A1", "B2", "C3"]))


if __name__ == "__main__":
    main()
