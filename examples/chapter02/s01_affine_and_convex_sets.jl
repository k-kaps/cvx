#=
    Chapter 2, Section 2.1: Affine and Convex Sets
        * Visualizing an affine set in R^2
        * Affine vs Convex Comparison
        * Cones TODO
=#
using Plots
using LaTeXStrings

# *** Visualizing Affine Sets in R^2 ***

# Some sample points: x_1 and x_2
x1::Vector{Float64} = [2.0, -4.5]
x2::Vector{Float64} = [-3.9, 8.5]

# As an example, some theta values from -2 to 3
ThetaAffine::Vector{Float64} = -2:0.01:3

# A is an affine combination of x1 and x2
A = x1 .* (1 .- ThetaAffine') .+ x2 .* ThetaAffine'

# Plot the line (Affine Combination)
plot(A[1, :], A[2, :], label = L"A", linewidth = 1, color = "black")

# Plot the two points x1 and x2
annotate!(x1[1], x1[2], text("($(x1[1]), $(x1[2]))", :bottom, :left, 10))
scatter!([x1[1]], [x1[2]], label = L"x_1")
annotate!(x2[1], x2[2], text("($(x2[1]), $(x2[2]))", :bottom, :left, 10))
scatter!([x2[1]], [x2[2]], label = L"x_2")

savefig("examples/chapter02/figures/s01_fig1_affine_set.png")


# *** Affine vs Convex Comparison ***
ThetaConvex::Vector{Float64} = 0:0.01:1

# C is a convex combination of x1 and x2
C = x1 .*(1 .- ThetaConvex') .+ x2 .* ThetaConvex'

# Plot the convex set along with the affine set
plot(A[1, :], A[2, :], label = L"A", linewidth = 1, color = "black")
plot!(C[1, :], C[2, :], label = L"C", linewidth = 1, color = "red")

# Plot the two points x1 and x2
annotate!(x1[1], x1[2], text("($(x1[1]), $(x1[2]))", :bottom, :left, 10))
scatter!([x1[1]], [x1[2]], label = L"x_1")
annotate!(x2[1], x2[2], text("($(x2[1]), $(x2[2]))", :bottom, :left, 10))
scatter!([x2[1]], [x2[2]], label = L"x_2")

savefig("examples/chapter02/figures/s01_fig2_affine_vs_convex.png")

# *** Cones ***
# TODO