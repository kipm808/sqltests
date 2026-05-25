# sqltests

A comprehensive SQL Server test client for validating mocksql behavior. This tool executes 460+ SQL test cases against a running mocksql server and validates the responses match expected outputs.

## Overview

`sqltests` is a TDS (Tabular Data Stream) protocol client built with [tiberius](https://github.com/prisma/tiberius) that:

- Executes SQL statements from `.sql` files
- Compares actual responses with `.expected` files
- Supports two modes: **validate** (compare results) and **record** (capture expected outputs)
- Organizes tests into logical suites for better coverage reporting
- Works with any SQL Server-compatible endpoint (mocksql, SQL Server, Azure SQL)

## Test Suite

### Statistics

- **460 total tests** across **16 test suites**
- Covers DDL, DML, DCL, TCL operations
- Tests standard SQL features and edge cases
- Includes 296 integration tests from mocksql core

### Test Suites

| Suite | Tests | Description |
|-------|-------|-------------|
| **DDL Operations Demo** | 6 | CREATE, ALTER, DROP, TRUNCATE |
| **DCL Operations Demo** | 5 | GRANT, REVOKE permissions |
| **TCL Operations Demo** | 10 | Transactions, savepoints, rollback |
| **SQL ACID Test Suite** | 18 | SQL standards compliance |
| **SQL Server Documentation Examples** | 22 | Common patterns from docs |
| **SQL Logic Test Suite** | 27 | Operators, expressions, functions |
| **Data Type Boundary Tests** | 8 | Numeric type edge cases |
| **JOIN Variations** | 6 | INNER, LEFT, RIGHT, FULL, CROSS joins |
| **NULL Handling Edge Cases** | 9 | Three-valued logic tests |
| **Aggregate Function Variations** | 8 | COUNT, SUM, AVG, MIN, MAX |
| **CRUD Operations** | 13 | INSERT, UPDATE, DELETE patterns |
| **WHERE Clause Patterns** | 9 | Complex filtering logic |
| **ORDER BY Patterns** | 6 | Sorting variations |
| **CASE Expressions** | 9 | Conditional logic |
| **SELECT Variations** | 8 | Query patterns |
| **Integration Tests** | 296 | Comprehensive feature coverage |

## Installation

### Prerequisites

- Rust toolchain (1.70+)
- Running mocksql server (or SQL Server endpoint)

### Build

```bash
cd sqltests
cargo build --release
```

## Usage

### Basic Usage

```bash
# Run all tests against mocksql (validates against .expected files)
cargo run

# Or use the compiled binary
./target/release/sqltests
```

### Record Mode

Record mode captures the actual server responses and saves them as `.expected` files. Use this when:
- Setting up new tests
- Updating expected behavior after mocksql changes
- Debugging test failures

```bash
# Record expected outputs
cargo run -- --record

# Or with the binary
./target/release/sqltests --record
```

### Configuration

Edit connection settings in `src/main.rs`:

```rust
let mut config = Config::new();
config.host("192.168.1.220");  // Change to your server IP
config.port(1433);
config.authentication(AuthMethod::sql_server("username", "password"));
config.trust_cert();
```

## Test File Format

Tests are organized in the `tsts/` directory:

### SQL Test File (`.sql`)

```sql
-- Test description comment
SELECT * FROM users WHERE id = 1;
```

### Expected Result File (`.expected`)

```json
{
  "success": true,
  "rows_affected": null,
  "error": null
}
```

For tests that should report rows affected:

```json
{
  "success": true,
  "rows_affected": 3,
  "error": null
}
```

### Test Sequence (sequence.json)

Tests are executed in the order defined in `tsts/sequence.json`:

```json
{
  "test_suites": [
    {
      "name": "DDL Operations Demo",
      "tests": [
        {
          "file": "01_ddl_drop_table.sql",
          "description": "DROP TABLE IF EXISTS"
        },
        {
          "file": "02_ddl_create_table.sql",
          "description": "CREATE TABLE",
          "report_rows_affected": false
        }
      ]
    }
  ]
}
```

**Fields:**
- `name`: Test suite name
- `tests`: Array of test cases
- `file`: SQL file name (relative to `tsts/`)
- `description`: Human-readable test description
- `report_rows_affected`: (optional) Whether to validate rows affected count
- `note`: (optional) Suite-level note displayed after tests

## Adding New Tests

### 1. Create SQL File

Create `tsts/my_new_test.sql`:

```sql
-- Test: Verify basic SELECT
SELECT id, name FROM users WHERE active = 1 ORDER BY name;
```

### 2. Generate Expected Output

Run in record mode to capture expected output:

```bash
cargo run -- --record
```

This creates `tsts/my_new_test.expected` automatically.

### 3. Add to sequence.json

Add the test to an existing suite or create a new one:

```json
{
  "name": "My Test Suite",
  "tests": [
    {
      "file": "my_new_test.sql",
      "description": "basic select with filtering"
    }
  ]
}
```

### 4. Validate

Run in validate mode to ensure it passes:

```bash
cargo run
```

## Test Output

### Successful Run

```
connecting to mocksql at 192.168.1.220:1433...
tcp connection established, starting tds handshake...
connected successfully!

=== ddl operations demo ===
1. drop table if exists
   SEND: DROP TABLE IF EXISTS Employees;
   RECV: Success
   ok drop table if exists
   validated ========================
2. create table
   SEND: CREATE TABLE Employees (id INT, name VARCHAR(100));
   RECV: Success
   ok create table
   validated ========================

summary: 460 total, 460 validated, 0 failed
```

### Failed Test

```
5. update with where condition
   SEND: UPDATE users SET active = 0 WHERE id = 99;
   RECV: Success
   validation failed ==================
      rows_affected: expected=Some(1), actual=Some(0)
```

## Test Categories

### DDL (Data Definition Language)

Tests for schema operations:
- CREATE TABLE
- ALTER TABLE (add/drop columns)
- DROP TABLE / DROP TABLE IF EXISTS
- TRUNCATE TABLE

### DML (Data Manipulation Language)

Tests for data operations:
- SELECT (various patterns)
- INSERT (single, multiple rows)
- UPDATE (with WHERE, multiple columns)
- DELETE (with conditions)

### DCL (Data Control Language)

Tests for permissions:
- GRANT (SELECT, INSERT, UPDATE, DELETE, ALL)
- REVOKE

### TCL (Transaction Control Language)

Tests for transactions:
- BEGIN TRANSACTION / BEGIN TRAN
- COMMIT TRANSACTION / COMMIT
- ROLLBACK TRANSACTION / ROLLBACK
- SAVEPOINT / ROLLBACK TO SAVEPOINT
- SET TRANSACTION ISOLATION LEVEL

### Query Features

- **Joins**: INNER, LEFT, RIGHT, FULL, CROSS
- **Aggregation**: GROUP BY, HAVING, aggregate functions
- **Subqueries**: WHERE, FROM, SELECT list
- **Set Operations**: UNION, UNION ALL, INTERSECT, EXCEPT
- **CASE Expressions**: Simple and searched CASE
- **Sorting**: ORDER BY with multiple columns and directions
- **Pagination**: TOP, OFFSET...FETCH
- **CTEs**: Common Table Expressions (WITH clause)

### Data Types

Boundary tests for:
- INT, BIGINT, SMALLINT
- FLOAT, REAL
- DECIMAL, NUMERIC
- MONEY, SMALLMONEY
- BIT
- VARCHAR, NVARCHAR
- DATETIME, DATETIME2
- UNIQUEIDENTIFIER
- VARBINARY

### NULL Handling

- NULL in arithmetic (`NULL + 5 = NULL`)
- NULL in comparisons (`NULL = NULL` is NULL, not TRUE)
- NULL in logical operations (AND, OR, NOT)
- IS NULL / IS NOT NULL
- COALESCE / ISNULL functions

## Development

### Running Tests

```bash
# Run all tests
cargo run

# Build and run release version
cargo build --release
./target/release/sqltests

# Record mode for updating expectations
cargo run -- --record
```

### Project Structure

```
sqltests/
├── Cargo.toml              # Dependencies and metadata
├── src/
│   └── main.rs             # Test runner implementation
├── tsts/                   # Test files directory
│   ├── sequence.json       # Test execution order
│   ├── *.sql               # SQL test files
│   └── *.expected          # Expected result files
└── tiberius-patched/       # Patched tiberius TDS client
```

### Dependencies

- **tiberius**: TDS protocol client for SQL Server
- **tokio**: Async runtime
- **serde/serde_json**: JSON serialization for test results
- **clap**: Command-line argument parsing

## Troubleshooting

### Connection Refused

```
Error: Connection refused (os error 111)
```

**Solution**: Ensure mocksql is running on the specified host/port:

```bash
# Start mocksql
cd mocksql
cargo run -- --no-daemon /tmp/testdata
```

### TLS Certificate Issues

```
Error: TLS handshake failed
```

**Solution**: Use `config.trust_cert()` in the connection config, or install mocksql's certificate:

```bash
# On mocksql server
cp /tmp/testdata/server.crt /usr/local/share/ca-certificates/mocksql.crt
update-ca-certificates
```

### Test Failures After Code Changes

If you've modified mocksql and tests fail:

1. Review the actual vs expected output
2. If the new behavior is correct, update expectations:
   ```bash
   cargo run -- --record
   ```
3. Re-run validation:
   ```bash
   cargo run
   ```

### Missing Test Files

```
Error: No such file or directory (os error 2)
```

**Solution**: Ensure you're running from the `sqltests/` directory and `tsts/sequence.json` exists.

## Testing Against Real SQL Server

sqltests can validate behavior against actual SQL Server:

```rust
// src/main.rs
let mut config = Config::new();
config.host("your-sql-server.com");
config.port(1433);
config.authentication(AuthMethod::sql_server("sa", "YourPassword"));
config.database("testdb");
// Don't use trust_cert() for production servers with valid certs
```

This is useful for:
- Comparing mocksql behavior with SQL Server
- Validating test expectations
- Debugging compatibility issues

## CI/CD Integration

### GitHub Actions Example

```yaml
name: SQL Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Install Rust
        uses: actions-rs/toolchain@v1
        with:
          toolchain: stable
      
      - name: Start mocksql
        run: |
          cd mocksql
          cargo build --release
          ./target/release/mocksql --no-daemon /tmp/testdata &
          sleep 2
      
      - name: Run SQL tests
        run: |
          cd sqltests
          cargo run
```

## Performance

Test execution time varies by server and network:

- **Local mocksql**: ~5-10 seconds for 460 tests
- **Remote mocksql**: ~15-30 seconds (network latency)
- **SQL Server**: ~20-40 seconds (depends on server load)

The test runner executes tests sequentially to maintain deterministic state.

## Contributing

### Adding Test Coverage

Focus areas for new tests:
1. Edge cases for existing features
2. Error handling (malformed SQL, constraint violations)
3. Data type conversions
4. Character encoding (Unicode, collations)
5. Large dataset handling

### Test Guidelines

- **One test, one concern**: Each test should verify a single behavior
- **Clear descriptions**: Make test intent obvious
- **Deterministic**: Tests should pass consistently
- **Independent**: Tests should not depend on each other's side effects
- **Fast**: Keep tests focused and quick

### Pull Requests

When submitting tests:
1. Include both `.sql` and `.expected` files
2. Add entry to `sequence.json`
3. Ensure tests pass against mocksql
4. Include a brief description of what's being tested

## Related Projects

- [mocksql](../mocksql/README.md) - The mock SQL Server being tested
- [tiberius](https://github.com/prisma/tiberius) - Rust TDS client library

---

**Note**: This test suite is designed to validate mocksql behavior. When testing against real SQL Server, some tests may fail due to mocksql's intentional limitations (see [mocksql/unsupported.txt](../mocksql/unsupported.txt)).
