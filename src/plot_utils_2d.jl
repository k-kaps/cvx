#=
    File:   
        plot_utils_2d.jl

    Description:
        For use later on when plotting becomes complicated and repetitive
=#
using LaTeXStrings
using Plots
using Parameters

"""
    SetPlotConfig

# TODO
"""
@with_kw mutable struct SetPlotConfig
    set::Matrix{<:Real}
    name::String
    width::Int = 1
    color::String = "black"
end

"""
    PointPlotConfig

# TODO
"""
@with_kw struct PointsPlotConfig
    point::Vector{Vector{<:Real}}
    name::String
    size::Int = 1
    color::String = "blue"
end

"""
    plot_set_and_points(set_cfg::SetPlotConfig, points_cfg::PointPlotConfig) -> Nothing

# TODO
"""
function plot_set_and_points(set_cfg::SetPlotConfig, points_cfg::PointsPlotConfig)::Nothing
    plot(set_cfg.set[1, :], set_cfg.set[2, :], label=latexstring(set_cfg.name), linewidth=1, color=set_cfg.color)
end

