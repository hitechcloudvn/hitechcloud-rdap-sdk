//! Example: credentials come from `HITECHCLOUD_RDAP_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_rdap::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.system().health().await?;
    println!("{result}");
    Ok(())
}
