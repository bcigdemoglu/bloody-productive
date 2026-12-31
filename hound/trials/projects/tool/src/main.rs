fn main() {
    println!("{}", itoa::Buffer::new().format(include!(concat!(env!("OUT_DIR"), "/answer.rs"))));
}
