import { describe, test, expect } from "vitest";
import { Person, Student } from "./ClassInheritence.js";

describe("testing ClassInheritence", () => {
  const name = "John Doe";
  test("testing Student Class", () => {
    const student1 = new Student(name);
    console.log("student1", student1);
    expect(student1.name).toBe(name);
    expect(student1.profession).toBe("student");
  });

  test("testing Person Class", () => {
    const person = new Person(name);
    expect(person.name).toBe(name);
    expect(person.greet()).toBe(`Hello, ${name}`);
    expect(person.status()).toBe(`Hello ${name} how are you ?`);
  });
});
