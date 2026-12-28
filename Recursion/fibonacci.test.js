import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { fibonacci, printFibonacciChain } from "./fibonacci.js";

describe("Testing fibonacci of a number", () => {
  test("When the number is 0", () => {
    assert.deepEqual(fibonacci(0), 0);
  });

  test("When the number is 1", () => {
    assert.deepEqual(fibonacci(1), 1);
  });

  test("When there is no number", () => {
    assert.deepEqual(fibonacci(), false);
  });

  test("Testing fibonacci of 5", () => {
    assert.deepEqual(fibonacci(5), 5);
  });

  test("Testing fibonacci chain of 6", () => {
    assert.deepEqual(printFibonacciChain(6), "0,1,1,2,3,5");
  });
});
