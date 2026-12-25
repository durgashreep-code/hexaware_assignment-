"""Day 1 Set 1: Retail Order Desk. Python 3, standard library only."""
import csv
import random
import sys
import time
from datetime import datetime, timedelta


def linear_search(records, order_id):
    for i, row in enumerate(records):
        if row["orderId"] == order_id:
            return i
    return -1


def binary_search(records, order_id):
    low, high = 0, len(records) - 1
    while low <= high:
        mid = (low + high) // 2
        if records[mid]["orderId"] == order_id:
            return mid
        if records[mid]["orderId"] < order_id:
            low = mid + 1
        else:
            high = mid - 1
    return -1


def bubble_sort_amount(records):
    data = records[:]
    n = len(data)
    for pass_no in range(min(3, n - 1)):
        for j in range(n - 1 - pass_no):
            if data[j]["amount"] < data[j + 1]["amount"]:
                data[j], data[j + 1] = data[j + 1], data[j]
        print(f"Bubble pass {pass_no + 1}:",
              [round(x["amount"], 2) for x in data[:5]])
    for i in range(3, n):
        for j in range(n - 1 - i):
            if data[j]["amount"] < data[j + 1]["amount"]:
                data[j], data[j + 1] = data[j + 1], data[j]
    return data


def merge_sort_amount(records):
    if len(records) <= 1:
        return records[:]
    mid = len(records) // 2
    left = merge_sort_amount(records[:mid])
    right = merge_sort_amount(records[mid:])
    merged, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i]["amount"] >= right[j]["amount"]:
            merged.append(left[i]); i += 1
        else:
            merged.append(right[j]); j += 1
    return merged + left[i:] + right[j:]


def find_duplicates(records):
    seen, duplicates = set(), []
    for row in records:
        minute = row["createdAt"].replace(second=0, microsecond=0)
        key = (row["customerId"], row["amount"], minute)
        if key in seen:
            duplicates.append(row)
        else:
            seen.add(key)
    return duplicates


class Stack:
    def __init__(self):
        self.items = []
    def push(self, item):
        self.items.append(item)
    def pop(self):
        return self.items.pop() if self.items else None


class Queue:
    def __init__(self):
        self.items = []
        self.front = 0
    def enqueue(self, item):
        self.items.append(item)
    def dequeue(self):
        if self.front == len(self.items):
            return None
        item = self.items[self.front]
        self.front += 1
        return item


def greedy_change(amount, denominations):
    result = {}
    for coin in sorted(denominations, reverse=True):
        count, amount = divmod(amount, coin)
        if count:
            result[coin] = count
    return result if amount == 0 else None


def minimum_change_dp(amount, denominations):
    dp = [float("inf")] * (amount + 1)
    choice = [None] * (amount + 1)
    dp[0] = 0
    for value in range(1, amount + 1):
        for coin in denominations:
            if coin <= value and dp[value - coin] + 1 < dp[value]:
                dp[value] = dp[value - coin] + 1
                choice[value] = coin
    if dp[amount] == float("inf"):
        return None
    result, value = {}, amount
    while value:
        coin = choice[value]
        result[coin] = result.get(coin, 0) + 1
        value -= coin
    return result


def load_orders(path):
    with open(path, newline="", encoding="utf-8-sig") as file:
        rows = []
        for row in csv.DictReader(file):
            rows.append({
                "orderId": int(row["orderId"]),
                "customerId": row["customerId"],
                "amount": float(row["amount"]),
                "createdAt": datetime.fromisoformat(row["createdAt"])
            })
        return rows


def sample_orders(count=500):
    start = datetime(2026, 1, 1, 10, 0)
    return [{"orderId": i + 1, "customerId": f"C{i % 80:03}",
             "amount": round(random.uniform(50, 5000), 2),
             "createdAt": start + timedelta(minutes=i // 2)}
            for i in range(count)]


def main():
    random.seed(7)
    records = load_orders(sys.argv[1]) if len(sys.argv) > 1 else sample_orders()
    records.sort(key=lambda x: x["orderId"])
    target = records[len(records) // 2]["orderId"]
    print("Orders loaded:", len(records))
    print("Linear search index:", linear_search(records, target))
    print("Binary search index:", binary_search(records, target))

    started = time.perf_counter()
    bubble = bubble_sort_amount(records)
    print("Bubble sort seconds:", round(time.perf_counter() - started, 6))
    started = time.perf_counter()
    merge = merge_sort_amount(records)
    print("Merge sort seconds:", round(time.perf_counter() - started, 6))
    started = time.perf_counter()
    built_in = sorted(records, key=lambda x: x["amount"], reverse=True)
    print("Built-in sort seconds:", round(time.perf_counter() - started, 6))
    print("Sort results agree:", [x["orderId"] for x in merge] ==
          [x["orderId"] for x in built_in])

    duplicates = find_duplicates(records)
    print("Duplicate orders found:", len(duplicates))
    undo = Stack()
    undo.push({"orderId": target, "oldAmount": 250.0})
    print("Undo item:", undo.pop())
    dispatch = Queue()
    dispatch.enqueue(target)
    print("Next dispatch order:", dispatch.dequeue())

    # Greedy fails for denominations [4, 3, 1] and amount 6:
    # greedy gives 4+1+1 (3 coins); optimal is 3+3 (2 coins).
    coins, amount = [4, 3, 1], 6
    print("Greedy change:", greedy_change(amount, coins))
    print("DP minimum change:", minimum_change_dp(amount, coins))
    print("Complexities: linear O(n), binary O(log n), Bubble O(n^2),")
    print("Merge O(n log n), duplicate detection O(n) average time/O(n) space.")
    print("Stack push/pop O(1); Queue enqueue/dequeue O(1) amortized here.")


if __name__ == "__main__":
    main()
