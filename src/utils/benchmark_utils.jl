#=
    File:   
        benchmark_utils.jl

    Description:
        Some helpers for running benchmarks and storing benchmark results for algorithms 
=#
using BenchmarkTools
using Revise

NS_TO_US::Int64 = 1e3

mutable struct Alg{F}
    func::F
    name::String
    bench::Union{Nothing, NamedTuple}
end

"""
    process_results()
"""
function process_results(bench)
    processed_times = bench.times ./ NS_TO_US
	return (mean = mean(processed_times), min = minimum(processed_times), max = maximum(processed_times))
end

"""
    benchmark_algorithms(algorithms, input)
"""
function benchmark_algorithms!(algorithms, input)
    for algorithm in algorithms
        algorithm.bench = process_results(@benchmark $(algorithm.func)($input))
    end
    return Nothing
end