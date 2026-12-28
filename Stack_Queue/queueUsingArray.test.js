import { describe, test } from "node:test";
import assert from "node:assert/strict";
// import the class
import Queue from "./queueUsingArray.js";

// initialize the Queue object
const queueTest = new Queue();

describe("=============== Testing Queue Data Structure with Jest ===============", () => {
  test("Checking the Empty Queue", () => {
    assert.deepEqual(queueTest.getSize(), 0);
  });

  test("Printing the Empty Queue", () => {
    assert.deepEqual(queueTest.print(), "");
  });

  test("Enqueuing elements in the Queue", () => {
    queueTest.enqueue(10);
    assert.deepEqual(queueTest.print(), "10");
  });

  test("Enqueuing element and checking size of the Queue", () => {
    assert.deepEqual(queueTest.getSize(), 1);
  });

  test("Dequeuing elements from the Queue", () => {
    queueTest.dequeue();
    assert.deepEqual(queueTest.print(), "");
  });

  test("Dequeuing elements and checking size of the Queue", () => {
    assert.deepEqual(queueTest.getSize(), 0);
  });

  test("Dequeuing elements from an Empty Queue", () => {
    const emptyPop = queueTest.dequeue();
    assert.deepEqual(emptyPop, false);
  });

  test("Searching for a value", () => {
    queueTest.enqueue(10);
    queueTest.enqueue(234);
    queueTest.enqueue(10);
    queueTest.enqueue(99);
    assert.deepEqual(queueTest.search(10), 0);
  });

  test("Dequequing after Multiple Enqueue", () => {
    queueTest.dequeue();
    assert.deepEqual(queueTest.print(), "234,10,99");
  });
});
