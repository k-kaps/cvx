#=
    File:   
        plot_utils_2d.jl

    Description:
        Some plotting functions for use in experiments to keep the notebooks light
=#
using CairoMakie
using Revise
using LaTeXStrings

# Use the Latin Modern Sans Font
latin_modern_sans = to_font("/usr/share/texmf/fonts/opentype/public/lm/lmsans12-regular.otf")

"""
    plot_convex_hull(points, vertices, fig_title) -> figure

Plot the `points` and the convex hull for a set of `vertices` in 2D
"""
function plot_convex_hull(points, vertices, fig_title, save_path = Nothing)
    fig = Figure(fonts = (; regular = latin_modern_sans))
    ax = Axis(fig[1, 1], title = fig_title, titlefont=:regular, titlesize = 20)

    # Plot the interior points
    scatter!(ax, first.(points), last.(points), color = :red)
    # Plot the hull vertices
    scatter!(ax, first.(vertices), last.(vertices), color = :blue)
    # Plot a shaded polygon for the vertices
    poly!(ax, map(Point2f, vertices), alpha = 0.3, color = :red, strokecolor = :black, strokewidth = 1)

    # Save the file at the save_path (if provided)
    if save_path != Nothing
        save(save_path, fig)
    end
    return fig
end

"""
    plot_benchmark_results(benchmark_dict) -> figure
"""
function plot_benchmark_mean(algorithms::Vector{Alg}, fig_title, save_path = Nothing)
    # Extract the names and the respective mean times
    alg_names = []
    bench_means = []
    for algorithm in algorithms
        push!(alg_names, algorithm.name)
        push!(bench_means, algorithm.bench.mean)
    end

    fig = Figure(fonts = (; regular = latin_modern_sans))
    ax = Axis(fig[1, 1], title = fig_title, titlefont=:regular, titlesize = 20, xticks = (1:length(alg_names), alg_names))
    
    ylims!(ax, [0, maximum(bench_means) + 10])
    barplot!(ax, 1:length(alg_names), bench_means, strokecolor = :black, strokewidth = 1, bar_labels = :y)

    if save_path != Nothing
        save(save_path, fig)
    end
    
    return fig
end

"""
    plot_affine_and_convex_sample(points, sample) -> figure

Plot the `sample` of affine or convex sets for two `points` in 2D
"""
function plot_affine_and_convex_sample(points, sample, fig_title, save_path = Nothing)
    fig = Figure(fonts = (; regular = latin_modern_sans))
    ax = Axis(fig[1, 1], title = fig_title, titlefont=:regular, titlesize = 20)
    scatter!(ax, first.(points), last.(points), color = :red)
    scatter!(ax, first.(sample), last.(sample), color = :blue)
    if save_path != Nothing
        save(save_path, fig)
    end
    return fig
end