using Plots
using PlotThemes
using LaTeXStrings

x_1::Vector{Float64} = [2.0, -4.5]
x_2::Vector{Float64} = [-3.9, 8.5]

θ_list::Vector{Float64} = -2:0.01:3

# C is an affine combination of x_1 and x_2
C = x_1 .* (1 .- θ_list') .+ x_2 .* θ_list'

# Plot the line (Affine Combination)
plot(C[1, :], C[2, :], label=L"C", linewidth=1)

# Plot the two points x_1 & x_2
scatter!([x_1[1]], [x_1[2]], label=L"x_1")
scatter!([x_2[1]], [x_2[2]], label=L"x_2")