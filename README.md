# ring

A reimplementation of the `ping` utility in C — sends ICMP echo requests to a
host and reports round-trip times.

## Requirements

- A C compiler (`cc`, `gcc`, or `clang`)
- `make`

## Build

```sh
make
```

This compiles the sources in `src/` and produces the executable at `build/ring`.

## Run

```sh
make run
```

Builds if needed, then runs the program.

## Clean

```sh
make clean
```

Removes the `build/` directory and all compiled artifacts.
