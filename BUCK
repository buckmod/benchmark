load("//tests:upstream.bzl", "SUITES")

http_archive(
    name = "source",
    urls = ["https://codeload.github.com/google/benchmark/tar.gz/refs/tags/v1.10.0"],
    sha256 = "acc5c7c0fbed855c4aaa2d7c3c36fb82b0c15c28f4e151e3f679c2fc0aa404af",
    strip_prefix = "benchmark-1.10.0",
    type = "tar.gz",
    sub_targets = {
        "lib": [
            "src/benchmark.cc",
            "src/benchmark_api_internal.cc",
            "src/benchmark_name.cc",
            "src/benchmark_register.cc",
            "src/benchmark_runner.cc",
            "src/check.cc",
            "src/colorprint.cc",
            "src/commandlineflags.cc",
            "src/complexity.cc",
            "src/console_reporter.cc",
            "src/counter.cc",
            "src/csv_reporter.cc",
            "src/json_reporter.cc",
            "src/perf_counters.cc",
            "src/reporter.cc",
            "src/statistics.cc",
            "src/string_util.cc",
            "src/sysinfo.cc",
            "src/timers.cc",
        ],
        "include": ["include"],
        "src": ["src"],
        "main": ["src/benchmark_main.cc"],
    } | {"test_" + name: [path] for name, path in SUITES.items()},
    visibility = ["//tests:"],
)

prebuilt_cxx_library(
    name = "headers",
    header_only = True,
    header_dirs = [":source[include]"],
)

prebuilt_cxx_library(
    name = "internal",
    header_only = True,
    header_dirs = [":source[src]"],
    visibility = ["//tests:"],
)

cxx_library(
    name = "benchmark",
    srcs = [":source[lib]"],
    deps = [":internal"],
    exported_deps = [":headers"],
    preprocessor_flags = [
        '-DBENCHMARK_VERSION="1.10.0"',
        "-DBENCHMARK_HAS_PTHREAD_AFFINITY",
        "-D_FILE_OFFSET_BITS=64",
    ],
    exported_linker_flags = ["-pthread"],
    soname = "libbenchmark.so.1",
    visibility = ["PUBLIC"],
)

cxx_library(
    name = "benchmark_main",
    srcs = [":source[main]"],
    exported_deps = [":benchmark"],
    preferred_linkage = "static",
    visibility = ["PUBLIC"],
)
