import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { LinkedList } from "./LinkedList.js";

describe("Testing LinkedList Operations", () => {
  // inserting elements
  const linkedList = new LinkedList();
  const elements = [38, 56, 120, 331, 89];
  elements.forEach((ele) => linkedList.append(ele));
  test("Testing size of the list after append", () => {
    assert.deepEqual(linkedList.getLength(), 5);
  });

  test("Testing Linked List search when element is present ", () => {
    assert.deepEqual(linkedList.search(120), true);
  });

  test("Testing Linked List search when element is not present ", () => {
    assert.deepEqual(linkedList.search(121), false);
  });

  test("Testing deletion of an element which is present", () => {
    assert.deepEqual(linkedList.remove(38), true);
  });

  test("Testing deletion of an element which is not present", () => {
    assert.deepEqual(linkedList.remove(38), false);
  });

  test("Testing Linked List printing", () => {
    assert.deepEqual(linkedList.print(), "56 -> 120 -> 331 -> 89");
  });
  test("Testing Linked List search for first element", () => {
    assert.deepEqual(linkedList.search(56), true);
  });
});
