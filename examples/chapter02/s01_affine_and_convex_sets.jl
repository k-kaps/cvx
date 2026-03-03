#=
    Chapter 2, Section 2.1: Affine and Convex Sets
        * Visualizing an affine set in R^2
        * Affine vs Convex Comparison TODO
        * Cones TODO
=#
using Plots
using LaTeXStrings

# *** Visualizing Affine Sets in R^2 ***

# Some sample points: x_1 and x_2
x1::Vector{Float64} = [2.0, -4.5]
x2::Vector{Float64} = [-3.9, 8.5]

# As an example, some theta values from -2 to 3
θ::Vector{Float64} = -2:0.01:3

# C is an affine combination of x_1 and x_2
C = x1 .* (1 .- θ') .+ x2 .* θ'

# Plot the line (Affine Combination)
plot(C[1, :], C[2, :], label=L"C", linewidth=1)

# Plot the two points x_1 and x_2
scatter!([x1[1]], [x1[2]], label=L"x_1")
scatter!([x2[1]], [x2[2]], label=L"x_2")

savefig("examples/figures/s01_fig1_affine_set.png")

# *** Affine vs Convex Comparison ***
# TODO

# *** Cones ***
# TODO