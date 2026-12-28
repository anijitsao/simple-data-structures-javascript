import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { reverseArray, findMinimum, findOccurrence } from "./arrayRelated.js";

describe("Testing Array Reversal", () => {
  test("Testing when no array provided", () => {
    assert.strictEqual(reverseArray(), false);
  });

  test("Testing an Array having some elements", () => {
    const arrayToRevese = [12, 34, 45];
    assert.deepStrictEqual(reverseArray(arrayToRevese), [45, 34, 12]);
  });

  test("Testing when the Array is empty", () => {
    assert.deepStrictEqual(reverseArray([]), []);
  });
});

describe("Testing Occurrence of Characters", () => {
  test("Testing when the no Array provided", () => {
    assert.strictEqual(findOccurrence(), false);
  });

  test("Testing when Array has some elements", () => {
    const arrayToFindOccurrence = ["a", "b", "b", "e", "e"];
    assert.deepStrictEqual(findOccurrence(arrayToFindOccurrence), {
      a: 1,
      b: 2,
      e: 2,
    });
  });

  test("Testing when the Array is empty", () => {
    assert.deepStrictEqual(findOccurrence([]), {});
  });
});

describe("Testing Minumum of an Array", () => {
  test("Testing when an Array is provided", () => {
    assert.strictEqual(findMinimum([110, 2, 34, 22, 4]), 2);
  });
});
