#!/usr/bin/env python3
"""Generate synthetic orders deterministically. Usage: generate.py <order count>"""
import sys

MASK = (1 << 64) - 1
CATEGORIES = ["books", "electronics", "garden", "grocery", "office", "sports", "tools", "toys"]
STATUSES = ["paid", "open", "cancelled"]


def splitmix64(seed):
    while True:
        seed = (seed + 0x9E3779B97F4A7C15) & MASK
        z = seed
        z = ((z ^ (z >> 30)) * 0xBF58476D1CE4E5B9) & MASK
        z = ((z ^ (z >> 27)) * 0x94D049BB133111EB) & MASK
        yield z ^ (z >> 31)


def main():
    count = int(sys.argv[1])
    if not 1 <= count <= 10_000_000:
        sys.exit("order count out of range")
    numbers = splitmix64(20270101)

    def below(limit):
        return next(numbers) % limit

    write = sys.stdout.write
    write('{"orders":[\n')
    for number in range(1, count + 1):
        customer = below(max(count // 10, 1)) + 1
        category = CATEGORIES[below(len(CATEGORIES))]
        status = STATUSES[below(len(STATUSES))]
        items = ",".join(
            f'{{"sku":"SKU-{below(10000):04d}","quantity":{below(9) + 1},"unitPriceCents":{below(100000) + 1}}}'
            for _ in range(below(5) + 1)
        )
        separator = "," if number < count else ""
        write(f'{{"id":{number},"customerId":"C{customer:07d}","category":"{category}",'
              f'"status":"{status}","items":[{items}]}}{separator}\n')
    write("]}\n")


if __name__ == "__main__":
    main()
