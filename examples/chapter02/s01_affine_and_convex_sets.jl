#=
    Chapter 2, Section 2.1: Affine and Convex Sets
        * Visualizing an affine set in R^2
        * Affine vs Convex Comparison
        * Convex Hull TODO
        * Cones TODO
=#

using Pkg
Pkg.activate(joinpath(@__DIR__, "../../"))
using CVX
using LaTeXStrings
using Plots

# *** 
# Visualizing Affine Sets in R^2 
# ***

# Some sample points: x_1 and x_2
x1 = [2.0, -4.5]
x2 = [-3.9, 8.5]

# As an example, some theta values from -2 to 3
theta_affine = -2:0.01:3

# An affine combination of x1 and x2
affine_set = x1 .* (1 .- theta_affine') .+ x2 .* theta_affine'

# Plot the affine set
plot(affine_set[1, :], affine_set[2, :], label=L"A", linewidth=1, color="black")

# Plot the two points x1 and x2
annotate!(x1[1], x1[2], text("($(x1[1]), $(x1[2]))", :bottom, :left, 10))
scatter!([x1[1]], [x1[2]], label=L"x_1")
annotate!(x2[1], x2[2], text("($(x2[1]), $(x2[2]))", :bottom, :left, 10))
scatter!([x2[1]], [x2[2]], label=L"x_2")

savefig(joinpath(@__DIR__, "figures/s01_fig1_affine_set.png"))

# *** 
# Affine vs Convex Comparison 
# ***

# Theta range for convex will be between 0 and 1
theta_convex = 0:0.01:1

# A convex combination of x1 and x2
convex_set = x1 .* (1 .- theta_convex') .+ x2 .* theta_convex'

# Plot the convex set along with the affine set
plot(affine_set[1, :], affine_set[2, :], label=L"A", linewidth=1, color="black")
plot!(convex_set[1, :], convex_set[2, :], label=L"C", linewidth=1, color="red")

# Plot the two points x1 and x2
annotate!(x1[1], x1[2], text("($(x1[1]), $(x1[2]))", :bottom, :left, 10))
scatter!([x1[1]], [x1[2]], label=L"x_1")
annotate!(x2[1], x2[2], text("($(x2[1]), $(x2[2]))", :bottom, :left, 10))
scatter!([x2[1]], [x2[2]], label=L"x_2")

savefig(joinpath(@__DIR__, "figures/s01_fig2_affine_vs_convex.png"))

# *** Convex Hulls ***
# TODO

# *** Cones ***
# TODO