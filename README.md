# Google Benchmark for Buckmod

Build [Google Benchmark 1.10.0](https://github.com/google/benchmark/tree/v1.10.0) on Linux x86-64
with the consuming project's toolchain. Buck2 fetches the upstream
archive and verifies its SHA-256 digest.

Use `benchmark//:benchmark` for a custom entry point. Link
`benchmark//:benchmark_main` to get the upstream `main` and the core
library. Benchmark executables usually belong to a project's development
targets. Add `--dev` to the command below for a development dependency.

## Use the library

Add the package from the official Registry in a
[Buck2 C++ Starter](https://github.com/buckmod/buck2-cpp-starter) workspace.

```sh
./buckmod add buckmod/benchmark@1.10.0.1 --yes
./buck2 mod check
./buck2 mod inspect benchmark --targets
```

For a local checkout at `vendor/benchmark`, use
`./buckmod add buckmod/benchmark --path vendor/benchmark --yes` instead.

Include `<benchmark/benchmark.h>` and declare the dependency in your BUCK target.

```python
deps = ["benchmark//:benchmark"]
```

## Verify the port

Install DotSlash. The standalone test workspace uses
Clang with libc++ and LLD or GCC with libstdc++ under `/usr`.

```sh
./buck2 mod check
for cc in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler="$cc" -j 4 -- --timeout 900
done
tests/consumer.sh clang gcc
```

The upstream GoogleTest suites exercise registration, command-line
parsing, timing, statistics, memory accounting, profiling and reporting.
GoogleTest and GoogleMock are development dependencies. Hardware counter
tests skip when libpfm support is disabled. The consumer links
`benchmark_main` and executes a registered benchmark.

[The test definitions](tests/upstream.bzl) register only in the root
workspace. [The consumer test](tests/consumer.sh) loads the port through
a local dependency, runs both static PIC and shared executables, and
checks that the dynamic loader resolves the library under `buck-out`.
