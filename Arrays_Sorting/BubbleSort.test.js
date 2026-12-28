import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { bubbleSort } from "./BubbleSort.js";

describe("Testing Bubble Sort", () => {
  test("Testing Bubble Sort Ascending order", () => {
    const arrayToSort = [20, 35, 2, 78, 1, 4];
    assert.deepEqual(bubbleSort(arrayToSort), [1, 2, 4, 20, 35, 78]);
  });

  test("If no array present", () => {
    assert.strictEqual(bubbleSort(), false);
  });
});
