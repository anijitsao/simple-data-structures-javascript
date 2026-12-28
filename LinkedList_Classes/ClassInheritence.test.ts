import { describe, test } from "node:test";
import assert from "node:assert/strict";
import { Person, Student } from "./ClassInheritence.ts";

describe("testing ClassInheritence", () => {
  const name = "John Doe";
  test("testing Student Class", () => {
    const student1 = new Student(name);
    console.log("student1", student1);
    assert.deepEqual(student1.name, name);
    assert.deepEqual(student1.profession, "student");
  });

  test("testing Person Class", () => {
    const person = new Person(name);
    assert.deepEqual(person.name, name);
    assert.deepEqual(person.greet(), `Hello, ${name}`);
    assert.deepEqual(person.status(), `Hello ${name} how are you ?`);
  });
});
