# SurrealDB-Wrapper

A native [SurrealDB](https://surrealdb.com/) wrapper for Xojo, providing seamless database connectivity for Console, Desktop, and Web applications using Xojo's familiar `Database` interface.

## Features

- ✅ Extends Xojo's native `Database` class for familiar API usage
- ✅ Supports Console, Desktop, and Web applications
- ✅ Full CRUD operations via standard Xojo database methods
- ✅ Prepared statement support with parameter binding
- ✅ Transaction support (Begin, Commit, Rollback)
- ✅ Returns standard `RowSet` objects for query results
- ✅ Automatic type conversion for common data types

## Requirements

- **Xojo 2025r3+** (recommended)
- **SurrealDB** server instance (v1.x or later)

> 💡 For older Xojo versions, open the project in the `Old Version` folder and copy the `SurrealDB` module into your project.

## Installation

### Option 1: Global Install (Plugin Folder)
Copy `SurrealDB_Library.xojo_library` to your Xojo Plugins folder

### Option 2: Local Install (Project Folder)
Copy `SurrealDB_Library.xojo_library` to the same folder as your `.xojo_project` file.

---

## Quick Start

### Basic Connection

```xojo
// Create a new SurrealDB connection
Dim db As Database = New SurrealDB.SurrealDBConnection( _
    "http://localhost", _   // Host URL
    8000, _                 // Port
    "my_namespace", _       // Namespace (NS)
    "my_database", _        // Database name
    "root", _               // Username
    "password" _            // Password
)

// Connect to the database
db.Connect()
```

### Executing Queries

#### SELECT - Retrieving Data

```xojo
// Simple SELECT query
Dim rs As RowSet = db.SelectSQL("SELECT * FROM users")

// Iterate through results
For Each row As DatabaseRow In rs
    Print(row.Column("name").StringValue)
    Print(row.Column("email").StringValue)
Next
```

#### SELECT with Parameters

```xojo
// Using parameterized queries (prevents SQL injection)
Dim rs As RowSet = db.SelectSQL("SELECT * FROM users WHERE age > ?", 18)

For Each row As DatabaseRow In rs
    Print(row.Column("name").StringValue)
Next
```

#### INSERT - Adding Data

```xojo
// Create a new row
Dim row As New DatabaseRow
row.Column("name").StringValue = "John Doe"
row.Column("email").StringValue = "john@example.com"
row.Column("age").IntegerValue = 30
row.Column("active").BooleanValue = True

// Add to the database
db.AddRow("users", row)
```

#### UPDATE - Modifying Data

```xojo
// Update records using ExecuteSQL
db.ExecuteSQL("UPDATE users SET active = ? WHERE id = ?", True, "users:123")
```

#### DELETE - Removing Data

```xojo
// Delete records
db.ExecuteSQL("DELETE FROM users WHERE active = ?", False)
```

### Using Prepared Statements

Prepared statements provide better security and reusability for repeated queries:

```xojo
// Create a prepared statement
Dim ps As PreparedSQLStatement = db.Prepare("SELECT * FROM users WHERE name = ?")

// Bind values and execute
ps.Bind(0, "John Doe")
Dim rs As RowSet = ps.SelectSQL()

For Each row As DatabaseRow In rs
    Print(row.Column("email").StringValue)
Next
```

### Transaction Support

SurrealDB transactions are fully supported:

```xojo
// Begin a transaction
db.BeginTransaction()

Try
    db.ExecuteSQL("UPDATE accounts SET balance = balance - 100 WHERE id = ?", "account:1")
    db.ExecuteSQL("UPDATE accounts SET balance = balance + 100 WHERE id = ?", "account:2")
    
    // Commit if successful
    db.CommitTransaction()
Catch ex As RuntimeException
    // Rollback on error
    db.RollbackTransaction()
End Try
```

### Closing the Connection

```xojo
// Always close when done
db.Close()
```

---

## Complete Example (Console Application)

```xojo
// Console App - Run Event
Function Run(args() as String) As Integer
    // Create and connect to SurrealDB
    Dim db As Database = New SurrealDB.SurrealDBConnection( _
        "http://localhost", _
        8000, _
        "test", _      // Namespace
        "test", _      // Database
        "root", _      // Username
        "mypassword" _ // Password
    )
    db.Connect()
    
    // Query all records from the 'test' table
    Dim rs As RowSet = db.SelectSQL("SELECT * FROM test")
    
    // Print results
    For Each row As DatabaseRow In rs
        Print(row.Column("name").StringValue)
    Next
    
    // Wait for user input before closing
    Dim input As String = Input()
    
    // Clean up
    db.Close()
End Function
```

---

## API Reference

### SurrealDB.SurrealDBConnection

| Method | Description |
|--------|-------------|
| `Constructor(host, port, ns, db, user, password)` | Create a new connection with all parameters |
| `Connect()` | Establish connection to SurrealDB |
| `Close()` | Close the connection |
| `SelectSQL(sql, values...)` | Execute a SELECT query and return a RowSet |
| `ExecuteSQL(sql, values...)` | Execute INSERT/UPDATE/DELETE commands |
| `AddRow(tableName, row)` | Insert a DatabaseRow into a table |
| `Prepare(statement)` | Create a PreparedSQLStatement |
| `BeginTransaction()` | Start a new transaction |
| `CommitTransaction()` | Commit the current transaction |
| `RollbackTransaction()` | Cancel/rollback the current transaction |

### Connection Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `host` | String | SurrealDB server URL (e.g., `"http://localhost"`) |
| `port` | Integer | Server port (default: `8000`) |
| `ns` | String | Namespace name |
| `db` | String | Database name |
| `user` | String | Authentication username |
| `password` | String | Authentication password |

---

## Project Structure

```
SurrealDB-Wrapper/
├── Build/                    # Pre-built library file
│   └── SurrealDB_Library.xojo_library
├── Console/                  # Console application example
├── Desktop/                  # Desktop application example
├── Web/                      # Web application example
├── Old Version/              # Legacy support for older Xojo versions
└── README.md
```

---

## Troubleshooting

### Connection Issues
- Ensure your SurrealDB server is running and accessible
- Verify the host URL includes the protocol (`http://` or `https://`)
- Check that the port number matches your SurrealDB configuration
- Confirm username and password are correct

### Empty Results
- Verify the namespace and database names are correct
- Check that the table exists in your SurrealDB instance
- Use SurrealDB's web interface or CLI to verify data exists

---

## License

See [LICENSE](LICENSE) for details.

---

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## Links

- [SurrealDB Official Website](https://surrealdb.com/)
- [SurrealDB Documentation](https://docs.surrealdb.com/)
- [Xojo](https://www.xojo.com/)