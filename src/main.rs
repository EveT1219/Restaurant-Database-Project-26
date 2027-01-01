use postgres::{Client, NoTls};
use std::{thread, time::Duration};

fn connect() -> Client {
    let url = "host=localhost port=5433 user=postgres password=postgres dbname=tanchico";
    for _ in 0..30 {
        if let Ok(c) = Client::connect(url, NoTls) {
            return c;
        }
        thread::sleep(Duration::from_secs(1));
    }
    panic!("Could not connect. Is docker compose up running?");
}

fn main() {
    let mut client = connect();
    client.batch_execute(include_str!("schema.sql")).unwrap();
    println!("Connected, tables created.");
}