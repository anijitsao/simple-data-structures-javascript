import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { selectionSort } from "./SelectionSort.js";

describe("Testing Selection Sort", () => {
  test("Testing Selection Sort Ascending order", () => {
    const arrayToSort = [20, 35, 2, 78, 1, 4];
    assert.deepEqual(selectionSort(arrayToSort), [1, 2, 4, 20, 35, 78]);
  });

  test("If no array present", () => {
    assert.deepEqual(selectionSort(), false);
  });
});
