// import React from 'react';
import { useState, useActionState } from "react";

// styles
import "./styles.css";

function App() {
  const [users, formAction, isPending] = useActionState(fetchUsers, []);

  async function fetchUsers() {
    try {
      const result = await fetch("https://jsonplaceholder.typicode.com/users");
      const users = await result.json();

      // console.log("users fetched", users);
      return users;
    } catch (err) {
      console.log("Error:", err);
      return [];
    }
  }

  return (
    <form action={formAction}>
      <h3>Users List</h3>
      {isPending && "Loading..."}

      {users &&
        users.map((user) => {
          console.log("Name: ", user);
          return (
            <section key={user.id} className="user-card">
              <h4 className="user-name">{user.name}</h4>
              <h6 className="phone-number">Phone: {user.phone}</h6>
              <h6 className="phone-number">Email: {user.email}</h6>
              <h6 className="phone-number website">Website: {user.website}</h6>
            </section>
          );
        })}

      <br />
      <button className="btn">{isPending ? "Fetching" : "Fetch"}</button>
    </form>
  );
}

export default App;
