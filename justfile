# egui
build-egui:
    cargo build --release --features egui

run-egui:
    RUST_BACKTRACE=1 cargo run --features egui -- -goobers

# SDL
build-sdl:
    cargo build --release --features sdl

run-sdl:
    RUST_BACKTRACE=1 cargo run --features sdl -- -goobers

run-sdl-shareware:
    RUST_BACKTRACE=1 cargo run --features sdl -- -config ./shareware_config.toml

run-sdl-profile:
    sudo -E cargo flamegraph --features sdl --profile=dev -- run

run-sdl-demo NUM:
    cargo run --features sdl -- -timedemo {{ NUM }}

coverage-sdl:
    cargo tarpaulin --features sdl --ignore-tests --out Lcov

# Web
build-web:
    wasm-pack build --out-dir web/pkg --release --target web --features web

run-web: build-web
    miniserve ./web

build-all: build-egui build-web build-sdl

# Testing
test:
    RUST_BACKTRACE=1 cargo test --features egui

# Misc
profile:
    sudo -E cargo flamegraph --bench core_loop -- --bench

bench:
    cargo bench --features sdl

publish:
	cargo publish --features sdl
