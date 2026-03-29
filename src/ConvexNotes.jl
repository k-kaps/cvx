module ConvexNotes

#=
Algorithms

    Description:
        My implementations of some important algorithms

    Files:
        `convex_hull.jl` :  For computing the vertices of a convex hull for a set of points in 2D    
=#
include("algorithms/convex_hull.jl")
export  convex_hull_ipm, 
        convex_hull_gwm,
        convex_hull_graham_scan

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
        plot_benchmark_mean

end