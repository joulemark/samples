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

`generate.py <count>` writes the input with a fixed seed. `L/input.json` is not committed.

| Size | Orders | SHA-256 of the input |
|---|---|---|
| S | 1,000 | `757587c27fae527ff32c90650ad5114103550edb565d325b5807a0ce5f78ff9a` |
| L | 500,000 | `d487331ef21d6b436cb963c5587d33001e0b3267427c5357e6e429ac12de32c5` |
