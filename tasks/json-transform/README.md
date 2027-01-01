# json-transform

Origin: Joulemark. All data is synthetic.

## Input

One JSON object on standard input with an `orders` array. Each order has `id`, `customerId`, `category`, `status` (`paid`, `open`, `cancelled`), and `items` with `sku`, `quantity`, and `unitPriceCents`.

## Processing

Map the input to typed objects where the language supports it. The value of an order is the sum of `quantity * unitPriceCents` of its items. Only orders with status `paid` count. All amounts are integers in cents and need 64 bits.

## Output

One JSON object on standard output:

| Field | Content |
|---|---|
| `orderCount`, `totalCents` | Number and value of all paid orders |
| `categories` | `category`, `orderCount`, `totalCents` per category, sorted by category |
| `topCustomers` | `customerId`, `totalCents` of the 10 customers with the highest value, ties sorted by `customerId` |

## Files

All inputs are committed. They were generated with a fixed seed; the generator is in the Git history.

| Size | Orders | SHA-256 of the input |
|---|---|---|
| S | 1,000 | `757587c27fae527ff32c90650ad5114103550edb565d325b5807a0ce5f78ff9a` |
| L | 250,000 | `8b6dbc9cb839fba4306b1da8d8d14b1b81dd2f333bc73b77acbc95f40c49c058` |
