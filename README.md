# EngiTrail data challenge: Totals per group

A practice challenge from the [EngiTrail](https://engitrail.com) data track. Level: **Beginner**.
Interview type: **coding**.

## The problem

A small online shop keeps its customers, products, orders and reviews in a database
(`data/shop.sql`). Every Monday the team builds a little report by hand: how many orders are in each
status, how busy each month was, how well each product is rated, who the loyal customers are, and how
much discount each kind of order got. Counting rows by eye is slow, and twice last month the numbers
were wrong.

Write one SQL query per question, each in its own file in `queries/`. Each query must work on
**any** data in these tables, not just the rows you can see: EngiTrail checks them against extra rows.

| File                   | Returns these columns                            | Which rows, in which order                                                                                                                                                                                                                                                                                                                                                                                                 |
| ---------------------- | ------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `orders-by-status.sql` | `status`, `orders`                               | One row per `status` that appears in `orders`. `orders` is how many orders have that status. Most orders first; same count by `status` A to Z.                                                                                                                                                                                                                                                                             |
| `monthly-orders.sql`   | `month`, `orders`, `coupon_orders`, `customers`  | One row per month that has orders. `month` is the first 7 characters of `ordered_at` (for example `2026-09`). `orders` counts every order in any status, `coupon_orders` counts the orders whose `coupon_code` isn't `NULL`, and `customers` counts the **different** customers who ordered that month. Oldest month first.                                                                                                |
| `product-ratings.sql`  | `product_id`, `reviews`, `ratings`, `avg_rating` | One row per product that has at least one review. `reviews` counts all its reviews, `ratings` counts the reviews that have stars (`rating` isn't `NULL`). `avg_rating` is the average of the stars only, **ignoring** reviews with a `NULL` rating, rounded to 2 decimal places; it is `NULL` when no review has stars. Highest `avg_rating` first, products with a `NULL` `avg_rating` last; same rating by `product_id`. |
| `loyal-customers.sql`  | `customer_id`, `paid_orders`, `spent_cents`      | Customers with **3 or more** `paid` orders. `paid_orders` counts only their `paid` orders and `spent_cents` adds up the `total_cents` of only those orders. Biggest `spent_cents` first; same amount by `customer_id`.                                                                                                                                                                                                     |
| `average-discount.sql` | `status`, `orders`, `avg_discount_cents`         | One row per `status`. `avg_discount_cents` is the average discount per order in that status, where an order with a `NULL` `discount_cents` **counts as 0** (it got no discount). Round to the nearest whole cent. By `status` A to Z.                                                                                                                                                                                      |

Notice the two averages treat `NULL` differently, on purpose. A review with no stars says nothing
about quality, so it stays out of `avg_rating`. An order with no discount really did get 0 off, so it
counts in `avg_discount_cents`.

## Constraints

- One `SELECT` statement per file. Don't change the tables, the data or `src/`.
- Return exactly the columns listed, with those names, in that order.
- Never write answers into the query, such as `WHERE customer_id IN (1, 2, 4)`: the extra rows will
  catch it.
- Know what you are counting: `COUNT(*)` counts rows, `COUNT(column)` skips `NULL`s and
  `COUNT(DISTINCT column)` counts different values. `AVG` skips `NULL`s too.
- Filter rows with `WHERE` before grouping, and filter groups with `HAVING` after.

## Done means

- All five queries return the right rows, in the right order, with the right columns, on any data.
- `avg_rating` ignores reviews with no stars, and `avg_discount_cents` counts no discount as 0.
- `loyal-customers` counts and sums `paid` orders only, and keeps customers with 3 or more.
- Ties are broken exactly as the table says.
- The starter tests and the template's own tests pass, and `npm run typecheck` is clean.

## Getting started

New to this? You need [Node.js](https://nodejs.org) 22.18 or newer. Then:

```sh
npm ci
npm test            # the starter tests fail until you write the queries
npm run typecheck
```

To see what a query returns while you work on it:

```sh
npm run query -- orders-by-status
```

1. On GitHub, click **Use this template** to make your own copy of this repository.
2. In EngiTrail, open the challenge and connect your copy.
3. Plan your approach on the challenge's Plan board, then build it on the branch EngiTrail
   creates and open a pull request.

When you submit, EngiTrail runs these tests plus extra checks of the same rules on the commit you
submit. Their code isn't shown, so build to the rules above rather than to the tests.
