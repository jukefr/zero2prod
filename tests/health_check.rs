use std::net::TcpListener;

#[tokio::test] // also acts as #[test] apparently
async fn health_check_works() {
    // the Arrange/Act/Assert is a testing thing standard way of doing things i guess
    // Arrange
    let address = spawn_app();
    let client = reqwest::Client::new(); // reqwest is just a request library

    // Act
    let response = client
        .get(&format!("{}/health_check", &address))
        .send()
        .await
        .expect("Failed to execute request.");

    // Assert
    assert!(response.status().is_success());
    assert_eq!(Some(0), response.content_length());
}

// this is like the only part thats actually "coupled" to the implementation apparently
fn spawn_app() -> String {
    let listener = TcpListener::bind("127.0.0.1:0").expect("Failed to bind random port");
    let port = listener.local_addr().unwrap().port(); // get the port randomly assigned
    let server = zero2prod::run(listener).expect("Failed to bind address");
    let _ = tokio::spawn(server); // when tokio is shutdown all spawned stuff is game ended
    format!("http://127.0.0.1:{}", port) // return the app adress
}
