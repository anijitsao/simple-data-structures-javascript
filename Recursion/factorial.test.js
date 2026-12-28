import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { factorial } from "./factorial.js";

describe("Testing factorial of a number", () => {
  test("When the number is 0", () => {
    assert.deepEqual(factorial(0), 1);
  });

  test("When the number is 1", () => {
    assert.deepEqual(factorial(1), 1)
  });

  test("When there is no number", () => {
    assert.deepEqual(factorial(), false);
  });

  test("Testing factorial of 5", () => {
    assert.deepEqual(factorial(5), 120);
  });
});
