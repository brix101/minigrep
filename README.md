# minigrep

A tiny `grep`: prints every line of a file that contains a word. A Rust
refresher project, following [chapter 12 of the Rust Book](https://doc.rust-lang.org/book/ch12-00-an-io-project.html).

```sh
cargo run -- to poem.txt                  # lines containing "to"
IGNORE_CASE=1 cargo run -- to poem.txt    # case-insensitive
cargo run -- to poem.txt > output.txt     # results to a file, errors still on screen
```

Everything after `--` goes to the program instead of to Cargo.

## Test files

| File | Try | What it checks |
| --- | --- | --- |
| `poem.txt` | `to`, `nobody`, `frog` | The Book's example (Emily Dickinson, public domain) |
| `samples/case.txt` | `rust` | Case: `Rust`, `rust`, `RUST`, and `rust` inside `Trust`/`frustrate`. Compare with `IGNORE_CASE=1` (milestone 5) |
| `samples/log.txt` | `ERROR`, `email`, `info` | A realistic use: finding lines in a log |
| `samples/unicode.txt` | `café`, `🦀`, `straße` | Non-English letters; `IGNORE_CASE=1` with `CAFÉ` |
| `samples/whitespace.txt` | `spaces`, `tab`, `newline` | Tabs, empty lines, and a last line with no newline |
| `samples/empty.txt` | anything | An empty file: no output, no crash |
| `nope.txt` (doesn't exist) | anything | The error message (milestones 3 and 6) |
| `samples/big.txt` | `needle` | 200,000 lines, 4 matches. Not committed: run `./samples/make-big.sh` first, then `time cargo run --release -- needle samples/big.txt` |

## Milestones

One per section of the chapter. Commit after each.

- [ ] 1. Read the search word and file path from the command line ([12.1](https://doc.rust-lang.org/book/ch12-01-accepting-command-line-arguments.html))
- [ ] 2. Read the file's contents ([12.2](https://doc.rust-lang.org/book/ch12-02-reading-a-file.html))
- [ ] 3. A `Config` struct, `Result` errors, and logic moved to `src/lib.rs` ([12.3](https://doc.rust-lang.org/book/ch12-03-improving-error-handling-and-modularity.html))
- [ ] 4. `search` written test-first, with lifetimes ([12.4](https://doc.rust-lang.org/book/ch12-04-testing-the-librarys-functionality.html))
- [ ] 5. Case-insensitive search with the `IGNORE_CASE` environment variable ([12.5](https://doc.rust-lang.org/book/ch12-05-working-with-environment-variables.html))
- [ ] 6. Errors to stderr with `eprintln!` ([12.6](https://doc.rust-lang.org/book/ch12-06-writing-to-stderr-instead-of-stdout.html))
- [ ] 7. Rewrite with iterators ([13.3](https://doc.rust-lang.org/book/ch13-03-improving-our-io-project.html))

New topics compared to `tasks`: command-line arguments, lifetimes (`'a`),
environment variables, a library crate (`lib.rs`) next to the binary, stderr.
