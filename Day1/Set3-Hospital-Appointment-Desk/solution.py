"""Day 1 Set 3: Hospital Appointment Desk."""
import random
import time


def linear_search(rows, patient_id):
    for i, row in enumerate(rows):
        if row["patientId"] == patient_id:
            return i
    return -1


def binary_search(rows, patient_id):
    low, high = 0, len(rows) - 1
    while low <= high:
        mid = (low + high) // 2
        if rows[mid]["patientId"] == patient_id:
            return mid
        if rows[mid]["patientId"] < patient_id:
            low = mid + 1
        else:
            high = mid - 1
    return -1


def priority_key(row):
    return (-row["urgency"], row["arrival"])


def selection_sort(rows):
    data = rows[:]
    swaps = 0
    for i in range(len(data)):
        best = i
        for j in range(i + 1, len(data)):
            if priority_key(data[j]) < priority_key(data[best]):
                best = j
        if best != i:
            data[i], data[best] = data[best], data[i]
            swaps += 1
    return data, swaps


def quick_sort(rows):
    if len(rows) <= 1:
        return rows[:]
    pivot = priority_key(rows[len(rows) // 2])
    less = [x for x in rows if priority_key(x) < pivot]
    equal = [x for x in rows if priority_key(x) == pivot]
    greater = [x for x in rows if priority_key(x) > pivot]
    return quick_sort(less) + equal + quick_sort(greater)


def find_double_bookings(rows):
    seen, duplicates = set(), []
    for row in rows:
        key = (row["patientId"], row["slot"])
        if key in seen:
            duplicates.append(row)
        seen.add(key)
    return duplicates


class Queue:
    def __init__(self):
        self.data, self.front = [], 0
    def enqueue(self, value):
        self.data.append(value)
    def dequeue(self):
        if self.front == len(self.data):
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


def max_appointments(intervals):
    """Maximum number of non-overlapping appointments using DP."""
    jobs = sorted(intervals, key=lambda x: x[1])
    ends = [job[1] for job in jobs]
    previous = []
    for i, (start, end, duration) in enumerate(jobs):
        compatible = -1
        for j in range(i - 1, -1, -1):
            if ends[j] <= start:
                compatible = j
                break
        previous.append(compatible)
    dp = [0] * (len(jobs) + 1)
    for i in range(1, len(jobs) + 1):
        include = 1 + dp[previous[i - 1] + 1]
        exclude = dp[i - 1]
        dp[i] = max(include, exclude)
    return dp[-1]


def main():
    random.seed(21)
    patients = [{"patientId": i, "urgency": random.randint(1, 5),
                 "arrival": i} for i in range(20000)]
    target = 15789
    start = time.perf_counter()
    for _ in range(1000):
        linear_search(patients, target)
    print("Linear search, 1,000 lookups:", round(time.perf_counter()-start, 6), "seconds")
    start = time.perf_counter()
    for _ in range(1000):
        binary_search(patients, target)
    print("Binary search, 1,000 lookups:", round(time.perf_counter()-start, 6), "seconds")

    appointments = [{"patientId": i, "urgency": random.randint(1, 5),
                     "arrival": random.randint(1, 100)} for i in range(100)]
    selected, swaps = selection_sort(appointments)
    start = time.perf_counter()
    quick = quick_sort(appointments)
    print("Selection sort swaps:", swaps)
    print("Quick sort time:", round(time.perf_counter()-start, 6), "seconds")
    print("Both sorts produce same priority order:",
          [priority_key(x) for x in selected] == [priority_key(x) for x in quick])

    slots = [{"patientId": i // 2, "slot": f"10:{i % 2:02}"} for i in range(20)]
    print("Double-booked slots:", len(find_double_bookings(slots)))
    tokens = Queue()
    tokens.enqueue("Walk-in-001")
    print("Next walk-in token:", tokens.dequeue())
    history = Stack()
    history.push("Patient-101 visited")
    print("Recent patient history:", history.pop())

    schedule = [(9, 11, 2), (10, 12, 3), (11, 13, 2),
                (13, 15, 2), (14, 17, 3)]
    print("DP maximum appointment count:", max_appointments(schedule))
    greedy_count, last_end = 0, -1
    for start_time, end_time, duration in sorted(schedule, key=lambda x: x[1]):
        if start_time >= last_end:
            greedy_count += 1
            last_end = end_time
    print("Greedy earliest-finish appointment count:", greedy_count)
    print("Complexities: linear O(n), binary O(log n), selection O(n^2),")
    print("quick sort average O(n log n), hash duplicate check O(n) average,")
    print("appointment DP O(n^2) in this simple implementation.")


if __name__ == "__main__":
    main()
