import { expect, it } from "vitest";
import { openShop, runQuery } from "../../../src/shop-db";

it("orders-by-status counts the orders in each status, most first", () => {
  expect(runQuery(openShop(), "orders-by-status")).toEqual([
    { status: "paid", orders: 11 },
    { status: "cancelled", orders: 3 },
    { status: "pending", orders: 2 },
    { status: "refunded", orders: 1 },
  ]);
});

it("product-ratings averages only the reviews that have stars", () => {
  expect(runQuery(openShop(), "product-ratings")).toEqual([
    { product_id: 1, reviews: 3, ratings: 2, avg_rating: 4.5 },
    { product_id: 4, reviews: 3, ratings: 3, avg_rating: 4.33 },
    { product_id: 2, reviews: 3, ratings: 2, avg_rating: 3.5 },
    { product_id: 5, reviews: 1, ratings: 1, avg_rating: 2 },
    { product_id: 3, reviews: 2, ratings: 0, avg_rating: null },
  ]);
});

it("average-discount counts an order with no discount as 0", () => {
  expect(runQuery(openShop(), "average-discount")).toEqual([
    { status: "cancelled", orders: 3, avg_discount_cents: 50 },
    { status: "paid", orders: 11, avg_discount_cents: 114 },
    { status: "pending", orders: 2, avg_discount_cents: 0 },
    { status: "refunded", orders: 1, avg_discount_cents: 0 },
  ]);
});
