using Plots
using LaTeXStrings

x1::Vector{Float64} = [2.0, -4.5]
x2::Vector{Float64} = [-3.9, 8.5]

θ::Vector{Float64} = -2:0.01:3

# C is an affine combination of x_1 and x_2
C = x1 .* (1 .- θ') .+ x2 .* θ'

# Plot the line (Affine Combination)
plot(C[1, :], C[2, :], label=L"C", linewidth=1)

# Plot the two points x_1 and x_2
scatter!([x1[1]], [x1[2]], label=L"x_1")
scatter!([x2[1]], [x2[2]], label=L"x_2")

savefig("examples/figures/ch1_affine_set.png")