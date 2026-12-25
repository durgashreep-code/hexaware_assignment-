"""Day 1 Set 2: Retail Banking Transaction Review."""
import random
import time
from datetime import datetime, timedelta


def linear_search(values, target):
    for i, value in enumerate(values):
        if value == target:
            return i
    return -1


def binary_search(values, target):
    low, high = 0, len(values) - 1
    while low <= high:
        mid = (low + high) // 2
        if values[mid] == target:
            return mid
        if values[mid] < target:
            low = mid + 1
        else:
            high = mid - 1
    return -1


def insertion_sort(rows):
    data = rows[:]
    for i in range(1, len(data)):
        item, j = data[i], i - 1
        while j >= 0 and data[j]["postedAt"] > item["postedAt"]:
            data[j + 1] = data[j]
            j -= 1
        data[j + 1] = item
    return data


def merge_sort(rows):
    if len(rows) <= 1:
        return rows[:]
    mid = len(rows) // 2
    left, right = merge_sort(rows[:mid]), merge_sort(rows[mid:])
    result, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i]["postedAt"] <= right[j]["postedAt"]:
            result.append(left[i]); i += 1
        else:
            result.append(right[j]); j += 1
    return result + left[i:] + right[j:]


def duplicate_postings(rows):
    groups, duplicates = {}, []
    for row in rows:
        key = (row["account"], row["amount"], row["merchant"])
        for previous_time, previous in groups.get(key, []):
            if abs((row["postedAt"] - previous_time).total_seconds()) <= 60:
                duplicates.append(row)
                break
        groups.setdefault(key, []).append((row["postedAt"], row))
    return duplicates


class Queue:
    def __init__(self):
        self.data, self.front = [], 0
    def enqueue(self, value):
        self.data.append(value)
    def dequeue(self):
        if self.front >= len(self.data):
            return None
        value = self.data[self.front]
        self.front += 1
        return value


class Stack:
    def __init__(self):
        self.data = []
    def push(self, value):
        self.data.append(value)
    def pop(self):
        return self.data.pop() if self.data else None


def divide_min_max(values):
    if len(values) == 1:
        return values[0], values[0]
    mid = len(values) // 2
    min1, max1 = divide_min_max(values[:mid])
    min2, max2 = divide_min_max(values[mid:])
    return min(min1, min2), max(max1, max2)


def main():
    random.seed(11)
    ids = list(range(100000, 200000))
    target = ids[75000]
    for label, search in (("Linear", linear_search), ("Binary", binary_search)):
        start = time.perf_counter()
        index = search(ids, target)
        print(f"{label} search: index={index}, time={time.perf_counter()-start:.6f}s")

    base = datetime(2026, 2, 1)
    transactions = [{"id": i, "postedAt": base + timedelta(minutes=random.randrange(500)),
                     "account": f"A{i % 40}", "amount": float(i % 1000),
                     "merchant": f"M{i % 15}"} for i in range(1000)]
    for name, sorter in (("Insertion", insertion_sort), ("Merge", merge_sort)):
        start = time.perf_counter()
        result = sorter(transactions)
        print(f"{name} sort: {len(result)} rows in {time.perf_counter()-start:.6f}s")
    print("Stable sort example: equal dates keep their original relative order.")
    print("Duplicate postings:", len(duplicate_postings(transactions)))

    backlog = Queue()
    backlog.enqueue("TXN-101")
    print("Review queue next:", backlog.dequeue())
    adjustments = Stack()
    adjustments.push("Adjustment-1")
    print("Reverse last adjustment:", adjustments.pop())

    amounts = [round(random.uniform(1, 100000), 2) for _ in range(10000)]
    print("Divide-and-conquer min/max:", divide_min_max(amounts))
    print("Brute-force min/max:", (min(amounts), max(amounts)))
    print("Complexities: binary O(log n), linear O(n), insertion O(n^2),")
    print("merge O(n log n), hash duplicate detection O(n) average time,")
    print("divide-and-conquer min/max O(n) time and O(log n) recursion space.")


if __name__ == "__main__":
    main()
