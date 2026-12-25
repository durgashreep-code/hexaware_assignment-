"""Day 2 Set 1: E-Commerce Catalogue and Traffic Analysis.""" 
from collections import deque
from time import perf_counter


class Node:
    def __init__(self, value):
        self.value, self.left, self.right = value, None, None


def bst_insert(root, value):
    if root is None:
        return Node(value)
    if value < root.value:
        root.left = bst_insert(root.left, value)
    elif value > root.value:
        root.right = bst_insert(root.right, value)
    return root


def bst_search(root, value):
    while root:
        if value == root.value:
            return True
        root = root.left if value < root.value else root.right
    return False


def inorder(node):
    return inorder(node.left) + [node.value] + inorder(node.right) if node else []


def preorder(node):
    return [node.value] + preorder(node.left) + preorder(node.right) if node else []


def postorder(node):
    return postorder(node.left) + postorder(node.right) + [node.value] if node else []


class ChainedHashTable:
    def __init__(self, size=7):
        self.buckets = [[] for _ in range(size)]
    def _index(self, key):
        return sum(ord(ch) for ch in key) % len(self.buckets)
    def put(self, key, value):
        bucket = self.buckets[self._index(key)]
        for i, (old_key, _) in enumerate(bucket):
            if old_key == key:
                bucket[i] = (key, value)
                return
        bucket.append((key, value))
    def get(self, key):
        for old_key, value in self.buckets[self._index(key)]:
            if old_key == key:
                return value
        return None


def deployment_order(graph):
    indegree = {node: 0 for node in graph}
    for neighbours in graph.values():
        for nxt in neighbours:
            indegree[nxt] = indegree.get(nxt, 0) + 1
            graph.setdefault(nxt, [])
    queue = deque([node for node in indegree if indegree[node] == 0])
    order = []
    while queue:
        node = queue.popleft()
        order.append(node)
        for nxt in graph[node]:
            indegree[nxt] -= 1
            if indegree[nxt] == 0:
                queue.append(nxt)
    return order if len(order) == len(indegree) else None


def has_cycle(graph):
    state = {}
    def visit(node):
        state[node] = 1
        for nxt in graph.get(node, []):
            if state.get(nxt) == 1:
                return True
            if state.get(nxt, 0) == 0 and visit(nxt):
                return True
        state[node] = 2
        return False
    return any(state.get(node, 0) == 0 and visit(node) for node in graph)


def busiest_window(values, width=3):
    if len(values) < width:
        return None
    current = sum(values[:width])
    best_sum, best_start = current, 0
    for i in range(width, len(values)):
        current += values[i] - values[i - width]
        if current > best_sum:
            best_sum, best_start = current, i - width + 1
    return best_start, best_start + width - 1, best_sum


def gift_card_pairs(values, target):
    left, right, pairs = 0, len(values) - 1, []
    while left < right:
        total = values[left] + values[right]
        if total == target:
            pairs.append((values[left], values[right]))
            left += 1
            right -= 1
        elif total < target:
            left += 1
        else:
            right -= 1
    return pairs


def main():
    categories = ["Electronics", "Books", "Clothing", "Home", "Beauty",
                  "Sports", "Toys", "Grocery", "Mobiles", "Laptops",
                  "Fiction", "Nonfiction", "Men", "Women", "Kitchen"]
    root = None
    for category in categories:
        root = bst_insert(root, category)
    print("BST search for Books:", bst_search(root, "Books"))
    print("Inorder:", inorder(root))
    print("Preorder:", preorder(root))
    print("Postorder:", postorder(root))

    table = ChainedHashTable()
    sku_map = {}
    for i in range(100000):
        sku = f"SKU{i:06}"
        table.put(sku, f"Product-{i}")
        sku_map[sku] = f"Product-{i}"
    # Deliberately find two keys that share a bucket.
    collision_a, collision_b = "AB", "BA"
    table.put(collision_a, "Product-A")
    table.put(collision_b, "Product-B")
    print("Chaining collision bucket:", table.buckets[table._index(collision_a)])
    target = "SKU099999"
    start = perf_counter()
    chained_result = table.get(target)
    chain_time = perf_counter() - start
    start = perf_counter()
    dict_result = sku_map.get(target)
    dict_time = perf_counter() - start
    print("Chained lookup:", chained_result, f"{chain_time:.8f}s")
    print("Dictionary lookup:", dict_result, f"{dict_time:.8f}s")

    services = {"cart": ["pricing"], "pricing": ["inventory"],
                "inventory": ["payment"], "payment": ["notification"],
                "notification": []}
    print("Deployment order:", deployment_order(services))
    circular = {"cart": ["pricing"], "pricing": ["inventory"],
                "inventory": ["cart"]}
    print("Circular dependency detected:", has_cycle(circular))

    hourly_requests = [120, 150, 180, 300, 280, 250, 190, 170,
                       160, 140, 130, 125, 110, 100, 95, 90,
                       85, 80, 75, 70, 65, 60, 55, 50]
    start_hour, end_hour, total = busiest_window(hourly_requests)
    print(f"Busiest 3-hour window: hours {start_hour}-{end_hour}, "
          f"requests={total}, average={total / 3:.2f}")
    order_values = [10, 20, 30, 40, 50, 60, 70]
    print("Gift-card pairs for 70:", gift_card_pairs(order_values, 70))


if __name__ == "__main__":
    main()
