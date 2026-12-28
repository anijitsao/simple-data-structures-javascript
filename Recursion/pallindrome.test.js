import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { isPallindrome } from "./pallindrome.js";

describe("Testing isPallindrome of a string", () => {
  test("When the string is empty", () => {
    assert.deepEqual(isPallindrome(" "), true);
  });

  test("When the string is one letter", () => {
    assert.deepEqual(isPallindrome("m"), true);
  });

  test("When there is no string", () => {
    assert.deepEqual(isPallindrome(), false);
  });

  test("Testing isPallindrome of madam", () => {
    assert.deepEqual(isPallindrome("madam"), true);
  });

  test("Testing isPallindrome of mad", () => {
    assert.deepEqual(isPallindrome("mad"), false);
  });
});
