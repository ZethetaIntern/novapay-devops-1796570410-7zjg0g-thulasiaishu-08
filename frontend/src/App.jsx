
import { useEffect, useState } from "react";

function App() {
  const [backendStatus, setBackendStatus] = useState("Checking...");
  const [message, setMessage] = useState("");

  useEffect(() => {
    fetch("http://localhost:5000/health")
      .then((response) => response.json())
      .then((data) => {
        setBackendStatus(data.status);
        setMessage(data.message);
      })
      .catch(() => {
        setBackendStatus("DOWN");
        setMessage("Unable to connect to backend");
      });
  }, []);

  return (
    <div>
      <h1>NovaPay Digital Bank</h1>
      <h2>Backend Connection</h2>
      <p>Status: {backendStatus}</p>
      <p>{message}</p>
    </div>
  );
}

export default App;
