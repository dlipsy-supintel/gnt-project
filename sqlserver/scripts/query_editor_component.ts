import React, { useState } from "react";

export const QueryEditor = () => {
  const [query, setQuery] = useState("");
  const [results, setResults] = useState<any[]>([]);
  const [error, setError] = useState("");

  const executeQuery = async () => {
    setError("");
    try {
      const response = await fetch("/api/query", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ query }),
      });
      const data = await response.json();

      if (!response.ok) {
        setError(data.error || "Unknown error");
      } else {
        setResults(data.rows);
      }
    } catch (err) {
      setError("Failed to execute query.");
    }
  };

  return (
    <div className="space-y-4">
      <textarea
        className="w-full h-40 p-2 border rounded"
        placeholder="Write your SQL query here..."
        value={query}
        onChange={(e) => setQuery(e.target.value)}
      />
      <button className="px-4 py-2 text-white bg-blue-500 rounded" onClick={executeQuery}>
        Run Query
      </button>
      {error && <div className="text-red-500">{error}</div>}
      <table className="table-auto w-full mt-4">
        <thead>
          <tr>{results[0] && Object.keys(results[0]).map((key) => <th key={key}>{key}</th>)}</tr>
        </thead>
        <tbody>
          {results.map((row, index) => (
            <tr key={index}>
              {Object.values(row).map((value, i) => (
                <td key={i}>{value}</td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};
