use tiberius::{Client, Config, AuthMethod};
use tokio::net::TcpStream;
use tokio_util::compat::TokioAsyncWriteCompatExt;
use serde::{Deserialize, Serialize};
use clap::Parser;
use std::fs;
use std::path::Path;

#[derive(Parser, Debug)]
#[command(name = "sqltests")]
#[command(about = "SQL Server test client for mocksql", long_about = None)]
struct Args {
    /// Record server responses to expected output files
    #[arg(short, long)]
    record: bool,
}

#[derive(Debug, Deserialize, Serialize)]
struct TestSequence {
    test_suites: Vec<TestSuite>,
}

#[derive(Debug, Deserialize, Serialize)]
struct TestSuite {
    name: String,
    tests: Vec<TestCase>,
    #[serde(skip_serializing_if = "Option::is_none")]
    note: Option<String>,
}

#[derive(Debug, Deserialize, Serialize)]
struct TestCase {
    file: String,
    description: String,
    #[serde(default)]
    report_rows_affected: bool,
}

#[derive(Debug, Serialize, Deserialize, PartialEq)]
struct TestResult {
    success: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    rows_affected: Option<u64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    error: Option<String>,
}

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let args = Args::parse();

    let mut config = Config::new();
    config.host("192.168.1.220");
    config.port(1433);
    config.authentication(AuthMethod::sql_server("nobody", "dontcare"));
    config.trust_cert();

    println!("connecting to mocksql at 192.168.1.220:1433...");
    let tcp = TcpStream::connect(config.get_addr()).await?;
    tcp.set_nodelay(true)?;
    println!("tcp connection established, starting tds handshake...");
    let mut client = Client::connect(config, tcp.compat_write()).await?;
    println!("connected successfully!");

    if args.record {
        println!("record mode: writing expected responses to tsts/*.expected files");
    }

    // Load test sequence from JSON
    let sequence_json = fs::read_to_string("tsts/sequence.json")?;
    let sequence: TestSequence = serde_json::from_str(&sequence_json)?;

    let mut total_tests = 0;
    let mut passed_tests = 0;
    let mut failed_tests = 0;

    // Run all test suites
    for suite in sequence.test_suites {
        println!("=== {} ===", suite.name.to_lowercase());

        for (i, test) in suite.tests.iter().enumerate() {
            total_tests += 1;
            let test_passed = run_test(&mut client, test, i + 1, args.record).await?;
            if test_passed {
                passed_tests += 1;
            } else {
                failed_tests += 1;
            }
        }

        if let Some(note) = suite.note {
            println!("{}", note);
        }
    }

    // Print summary
    println!("summary: {} total, {} validated, {} failed", total_tests, passed_tests, failed_tests);

    if args.record {
        println!("expected response files saved successfully");
    }

    Ok(())
}

async fn run_test(
    client: &mut Client<tokio_util::compat::Compat<TcpStream>>,
    test: &TestCase,
    number: usize,
    record_mode: bool,
) -> Result<bool, Box<dyn std::error::Error>> {
    let file_path = Path::new("tsts").join(&test.file);
    let sql = fs::read_to_string(&file_path)?;

    // Parse SQL file: extract statements (skip comments and empty lines)
    let statements: Vec<String> = sql
        .lines()
        .filter(|line| {
            let trimmed = line.trim();
            !trimmed.is_empty() && !trimmed.starts_with("--")
        })
        .map(|s| s.to_string())
        .collect();

    // Handle single vs multiple statements
    let result = if statements.len() == 1 {
        // Single statement
        let stmt = &statements[0];
        println!("{}. {}", number, test.description.to_lowercase());
        println!("   SEND: {}", stmt);

        if test.report_rows_affected {
            let exec_result = client.execute(stmt.as_str(), &[]).await?;
            let rows = exec_result.total();
            println!("   RECV: {} rows affected", rows);
            println!("   ok updated {} rows", rows);

            TestResult {
                success: true,
                rows_affected: Some(rows),
                error: None,
            }
        } else {
            client.execute(stmt.as_str(), &[]).await?;
            println!("   RECV: Success");
            println!("   ok {}", test.description.to_lowercase());

            TestResult {
                success: true,
                rows_affected: None,
                error: None,
            }
        }
    } else {
        // Multiple statements
        println!("{}. {}", number, test.description.to_lowercase());
        let mut total_rows = 0u64;

        for stmt in &statements {
            println!("   SEND: {}", stmt);
            let exec_result = client.execute(stmt.as_str(), &[]).await?;
            total_rows += exec_result.total();
            println!("   RECV: Success");
        }

        println!("   ok {} ({} statements)", test.description.to_lowercase(), statements.len());

        TestResult {
            success: true,
            rows_affected: if total_rows > 0 { Some(total_rows) } else { None },
            error: None,
        }
    };

    if record_mode {
        save_expected_result(&test.file, &result)?;
        Ok(true)
    } else {
        // Validate mode: check against expected
        validate_result(&test.file, &result)
    }
}

fn save_expected_result(sql_file: &str, result: &TestResult) -> Result<(), Box<dyn std::error::Error>> {
    // Generate expected filename: change .sql to .expected
    let expected_file = sql_file.replace(".sql", ".expected");
    let expected_path = Path::new("tsts").join(expected_file);

    let json = serde_json::to_string_pretty(result)?;
    fs::write(expected_path, json)?;

    Ok(())
}

fn validate_result(sql_file: &str, actual: &TestResult) -> Result<bool, Box<dyn std::error::Error>> {
    let expected_file = sql_file.replace(".sql", ".expected");
    let expected_path = Path::new("tsts").join(&expected_file);

    // Check if expected file exists
    if !expected_path.exists() {
        println!("   warning: no expected file found ({})", expected_file);
        println!("   run with --record to create expected output files");
        return Ok(true); // Don't fail if no expected file exists
    }

    // Load expected result
    let expected_json = fs::read_to_string(&expected_path)?;
    let expected: TestResult = serde_json::from_str(&expected_json)?;

    // Compare
    if actual == &expected {
        println!("   validated ========================");
        Ok(true)
    } else {
        println!("   validation failed ==================");
        print_delta(&expected, actual);
        Ok(false)
    }
}

fn print_delta(expected: &TestResult, actual: &TestResult) {
    if expected.success != actual.success {
        println!("      success: expected={}, actual={}", expected.success, actual.success);
    }

    if expected.rows_affected != actual.rows_affected {
        println!("      rows_affected: expected={:?}, actual={:?}",
                 expected.rows_affected, actual.rows_affected);
    }

    if expected.error != actual.error {
        println!("      error: expected={:?}, actual={:?}",
                 expected.error, actual.error);
    }
}
