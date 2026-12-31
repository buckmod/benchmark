#include <benchmark/benchmark.h>

static void Sum(benchmark::State& state) {
    int value = 0;
    for (auto _ : state) {
        benchmark::DoNotOptimize(++value);
    }
}

BENCHMARK(Sum)->Iterations(5);
