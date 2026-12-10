import { expect, it } from "vitest";
import { openShop, runSql } from "../src/shop-db";

it("loads the shop with its four tables", () => {
  const db = openShop();
  expect(runSql(db, "SELECT COUNT(*) AS n FROM customers")).toEqual([{ n: 8 }]);
  expect(runSql(db, "SELECT COUNT(*) AS n FROM products")).toEqual([{ n: 6 }]);
  expect(runSql(db, "SELECT COUNT(*) AS n FROM orders")).toEqual([{ n: 17 }]);
  expect(runSql(db, "SELECT COUNT(*) AS n FROM reviews")).toEqual([{ n: 12 }]);
});

it("says when a query file has only comments", () => {
  expect(() => runSql(openShop(), "-- todo\n/* later */", "queries/x.sql")).toThrow(
    "queries/x.sql isn't written yet",
  );
});
