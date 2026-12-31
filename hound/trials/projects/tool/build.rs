// Writes a file that the program needs, so that this folder has to stay.
fn main() {
    let out = std::path::PathBuf::from(std::env::var_os("OUT_DIR").unwrap());
    std::fs::write(out.join("answer.rs"), "42").unwrap();
}
