SUITES = {
    "benchmark": "test/benchmark_gtest.cc",
    "benchmark_name": "test/benchmark_name_gtest.cc",
    "benchmark_random_interleaving": "test/benchmark_random_interleaving_gtest.cc",
    "benchmark_setup_teardown_cb_types": "test/benchmark_setup_teardown_cb_types_gtest.cc",
    "commandlineflags": "test/commandlineflags_gtest.cc",
    "memory_manager_ordering": "test/memory_manager_ordering_gtest.cc",
    "memory_results": "test/memory_results_gtest.cc",
    "min_time_parse": "test/min_time_parse_gtest.cc",
    "perf_counters": "test/perf_counters_gtest.cc",
    "profiler_manager": "test/profiler_manager_gtest.cc",
    "reporter_list": "test/reporter_list_gtest.cc",
    "statistics": "test/statistics_gtest.cc",
    "string_util": "test/string_util_gtest.cc",
    "time_unit": "test/time_unit_gtest.cc",
}

def register_tests():
    for name in SUITES:
        native.cxx_test(
            name = name,
            srcs = ["//:source[test_" + name + "]"],
            deps = ["//:benchmark", "//:internal", "googletest//:gmock_main"],
            link_style = "static_pic",
        )
