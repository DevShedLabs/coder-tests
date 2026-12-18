# Language Tests

https://coderide.dev

A collection of per-language test files used to exercise editor features such as
syntax highlighting, bracket matching, code folding, indentation,
auto-completion, diagnostics, go-to-definition, and find-references.

## Language matrix

| Language | File / project | Run tests | Requirements |
| --- | --- | --- | --- |
| Assembly | `assembly/test.s` | assemble, link, then run | macOS x86-64 assembler and linker |
| C | `c/test.c` | compile, then run | C compiler (C17) |
| C++ | `cpp/test.cpp` | compile, then run | C++ compiler (C++20) |
| Erlang | `erlang/test.erl` | compile, then run | Erlang/OTP |
| Dart | `dart/test.dart` | `dart run test.dart` | Dart SDK |
| Flutter | `flutter/` (Flutter app) | `flutter test` | Flutter SDK |
| Go | `go/test.go` | `go run test.go` | Go toolchain |
| Haskell | `haskell/test.hs` | compile, then run | GHC / Haskell toolchain |
| Lua | `lua/test.lua` | `lua test.lua` | Lua 5.4+ |
| POSIX Shell | `shell/test.sh` | `sh test.sh` | POSIX shell |
| Bash | `shell/test.bash` | `bash test.bash` | Bash 4+ |
| Zsh | `shell/test.zsh` | `zsh test.zsh` | Zsh 5+ |
| HTML/CSS/JS | `html/test.html` | open in a browser | none (static file) |
| Java | `java/Test.java` | compile, then run | JDK 21+ |
| Kotlin | `kotlin/test.kt`, `kotlin/test.kts` | compile/run, then script | Kotlin compiler |
| Elixir | `elixir/test.ex`, `elixir/test.exs` | `mix test` / run script | Elixir/Erlang/OTP |
| PHP | `php/test.php` | `php test.php` | PHP ≥ 8.1 |
| Python | `python/test.py` | `python -m unittest -v` | Python ≥ 3.10 |
| Ruby | `ruby/test.rb` | `ruby test.rb` | Ruby ≥ 3.4 |
| Rust | `rust/` (Cargo bin) | `cargo run` | Rust toolchain |
| Swift | `swift/` (SPM package) | `swift test` | Swift toolchain |
| TypeScript | `typescript/test.ts` | `npx tsx test.ts` | Node.js + `tsx`, or `tsc` |
| Zig | `zig/test.zig` | `zig test test.zig` | Zig ≥ 0.14 |

## Assembly — `assembly/test.s`

An x86-64 assembly program in Intel syntax covering arithmetic, comparisons,
conditional branches, RIP-relative addressing, external calls, and data
sections. These commands target macOS on Intel hardware:

```sh
cd assembly
as -arch x86_64 -o test.o test.s
cc -arch x86_64 test.o -o test
./test
```

## Erlang — `erlang/test.erl`

A runnable Erlang module covering records, maps, type specifications, pattern
matching, list comprehensions, processes, and message passing:

```sh
cd erlang
erlc test.erl
erl -noshell -s test main -s init stop
```

## Shell — `shell/test.sh`, `shell/test.bash`, `shell/test.zsh`

Three runnable shell tests cover POSIX shell, Bash, and Zsh syntax. They
exercise functions, case matching, arrays, associative arrays, traps, process
substitution, pipelines, parameter expansion, and shell-specific features:

```sh
cd shell
sh test.sh
bash test.bash
zsh test.zsh
```

## Flutter — `flutter/` (Flutter app)

A small Flutter application covering widgets, Material 3 theming, stateful
widgets, text input, callbacks, list building, lifecycle cleanup, and a widget
test:

```sh
cd flutter
flutter pub get
flutter test
flutter run
```

## Lua — `lua/test.lua`

A Lua script covering tables, metatables, closures, coroutines, string
patterns, assertions, and object-style method calls:

```sh
cd lua
lua test.lua
```

## Dart — `dart/test.dart`

A Dart program covering sealed classes, generics, records, extensions,
pattern-matching switch expressions, and asynchronous futures:

```sh
cd dart
dart run test.dart
```

## Kotlin — `kotlin/test.kt`, `kotlin/test.kts`

The Kotlin files cover data classes, enums, sealed interfaces, generics,
extension functions, lambdas, collection operations, ranges, and null safety:

```sh
cd kotlin
kotlinc test.kt -include-runtime -d test.jar
java -jar test.jar
kotlinc -script test.kts
```

## Elixir — `elixir/test.ex`, `elixir/test.exs`

The Elixir files cover modules, structs, typespecs, guards, pattern matching,
processes, message passing, tagged tuples, and ExUnit tests:

```sh
cd elixir
elixir test.ex
elixir test.exs
```

## Java — `java/Test.java`

A Java 21+ program covering records, sealed interfaces, generics, pattern
matching, streams, optionals, assertions, and `CompletableFuture`:

```sh
cd java
javac --enable-preview --release 27 Test.java
java --enable-preview Test
```

## C — `c/test.c`

```sh
cd c
cc -std=c17 -Wall -Wextra -pedantic -O2 test.c -o test
./test
```

## C++ — `cpp/test.cpp`

```sh
cd cpp
c++ -std=c++20 -Wall -Wextra -pedantic -O2 test.cpp -o test
./test
```

## Ruby — `ruby/test.rb`

```sh
cd ruby
ruby test.rb
```

## Go — `go/test.go`

A runnable example covering structs, interfaces, JSON, `defer`, goroutines,
channels, `select`, and an HTTP server.

```sh
cd go
go run test.go
```

## Haskell — `haskell/test.hs`

A runnable Haskell program covering algebraic data types, typeclasses, records,
pattern matching, guards, higher-order functions, `Either`, and `IO`.

Use `runghc` for this fixture. It runs the program without linking a native
executable, so it avoids incompatibilities between older GHC installations
and newer macOS SDK `.tbd` files:

```sh
cd haskell
runghc -Wall -Wextra test.hs
```

To check compilation without linking:

```sh
ghc -fno-code -Wall -Wextra test.hs
```

A native build with `ghc -o` is currently not recommended on macOS SDKs that
contain `arm64e.x1` entries. Older linkers report `tapi error: malformed file`
even though GHC successfully compiles the source. Fix that environment issue
by updating Xcode Command Line Tools, then verify the active tools with:

```sh
xcode-select -p
xcrun --find ld
```

## HTML / CSS / JS — `html/test.html`

Open the self-contained webpage in a browser:

```sh
open html/test.html
```

## PHP — `php/test.php`

```sh
cd php
php test.php
```

## Python — `python/test.py`

```sh
cd python
python -m unittest -v test
```

## Rust — `rust/` (Cargo project)

```sh
cd rust
cargo run
cargo test
cargo fmt --check
```

## Swift — `swift/` (Swift Package)

```sh
cd swift
swift build
swift test
```

## TypeScript — `typescript/test.ts`

```sh
cd typescript
npx tsc --noEmit --target es2022 --module esnext --strict test.ts
npx tsx test.ts
```

## Zig — `zig/test.zig`

```sh
cd zig
zig test test.zig
zig fmt --check test.zig
```

## How to test editor features

Across any language file, try:

| Feature | What to do |
| --- | --- |
| Highlighting | Scan for mis-colored comments, strings, and keywords. |
| Bracket matching | Click `{`, `(`, or `[` and jump between matching pairs. |
| Code folding | Fold function, class, struct, test, and comment blocks. |
| Indentation | Create a new line inside a block; paste and re-indent code. |
| Completion | Type a known identifier or method, such as `repo.` or `self.`. |
| Diagnostics | Introduce a typo and confirm the language server flags it. |
| Go-to-definition | Cmd/Alt-click an identifier to jump to its definition. |
| Find references | Find all references for a function or symbol. |
| Rename | Rename a symbol and check that cross-references update. |
| Formatting | Run the language formatter, such as `gofmt`, `rustfmt`, or `zig fmt`. |
