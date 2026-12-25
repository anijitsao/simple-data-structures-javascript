import { describe, test, expect } from "vitest";
import { Student } from "./ClassInheritence.js";

describe("testing ClassInheritence", () => {
  test("testing Student Class", () => {
    const student1 = new Student("John Doe");
    console.log("student1", student1);
    expect(student1.name).toBe("John Doe");
    expect(student1.profession).toBe("student");
  });
});
