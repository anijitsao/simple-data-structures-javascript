// this example shows class inheritence in JavaScript along with
// use of method overriding, super keyword

/**
 * Node JS uses Type stripping while using node ClassInheritence.ts from CLI
 * For production usage, use TypeScript with tsconfig.json
 */
export class Person {
  name: string;
  constructor(name: string) {
    this.name = name;
  }
  greet() {
    return `Hello, ${this.name}`;
  }

  status() {
    return `Hello ${this.name} how are you ?`;
  }
}

export class Student extends Person {
  profession = "student";
  constructor(name: string, profession = "student") {
    // Must call super constructor in derived class before accessing 'this'
    super(name); // access/supply Parent's property name
    this.profession = profession;
  }

  // method overriding
  status() {
    return `Hello Student ${this.name} how are you ?`;
  }
}

// initializing the object with a name
const student1 = new Student("John Doe");

// prints { name: 'John', profession: 'student' }
// in Browser it will show the Prototype
console.log("student1", student1);

// prints Hello John Doe
student1.greet();

// prints Hello Student John Doe how are you ?
student1.status();
