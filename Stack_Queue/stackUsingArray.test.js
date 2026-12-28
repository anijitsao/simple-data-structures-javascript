import { describe, test } from "node:test";
import assert from "node:assert/strict";
// import the class
import Stack from "./stackUsingArray.js";

// initialize the Stack object
const stackTest = new Stack();

describe("=============== Testing Stack Data Structure with Jest ===============", () => {
  test("Checking the Empty Stack", () => {
    // expect(stackTest.getSize()).toBe(0);
    assert.deepEqual(stackTest.getSize(), 0);
  });

  test("Printing the Empty Stack", () => {
    assert.deepEqual(stackTest.print(), "");
  });

  test("Pushing elements in the Stack", () => {
    stackTest.push(10);
    assert.deepEqual(stackTest.print(), "10");
  });

  test("Pushing element and checking size of the Stack", () => {
    assert.deepEqual(stackTest.getSize(), 1);
  });

  test("Popping elements from the Stack", () => {
    stackTest.pop();
    assert.deepEqual(stackTest.print(), "");
  });

  test("Popping elements and checking size of the Stack", () => {
    assert.deepEqual(stackTest.getSize(), 0);
  });

  test("Popping elements from an Empty Stack", () => {
    const emptyPop = stackTest.pop();
    assert.deepEqual(emptyPop, false);
  });

  test("Searching for a value", () => {
    stackTest.push(10);
    stackTest.push(234);
    stackTest.push(10);
    stackTest.push(99);
    assert.deepEqual(stackTest.search(10), 2);
  });
});
