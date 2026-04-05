module ConvexNotes

#=
Algorithms

    Description:
        My implementations of some important algorithms

    Files:
        `least_squares.jl` (TODO)
        `convex_hull.jl`
=#
include("algorithms/convex_hull.jl")
export  convex_hull_ipm, 
        convex_hull_gwm,
        convex_hull_graham_scan

#=
Concepts

    Description:
        Implementations of some of the concepts that are covered in the CVX book

    Files:
        `sets.jl`
        `cones.jl` (TODO)
        `functions.jl` (TODO)
=#
include("concepts/sets.jl")
export  n_affine_combinations, 
        n_convex_combinations

#=
Utilities

    Description:
        Utilities for plotting and benchmarking

    Files:
        `plot_utils.jl` : For plotting
        `benchmark_utils.jl` : For benchmarking algorithms 
=#
include("utils/benchmark_utils.jl")
export  Alg,
        benchmark_algorithms!

include("utils/plot_utils.jl")
export  plot_convex_hull, 
        plot_benchmark_mean,
        plot_affine_and_convex_sample

end