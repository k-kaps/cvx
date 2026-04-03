#=
    File:
        sets.jl
    Description:
        Functions for computing the affine and convex sets.
=#
using Random

function affine_combination(points::Vector{Vector{Float64}}, weights::Vector{Float64})
    @assert length(points) == length(weights)
    @assert isapprox(sum(weights), 1.0)

    x::Vector{Float64} = zeros(2)

    for (p, w) in zip(points, weights)
        x .+= w .* p
    end

    return x
end

"""
	n_affine_combinations(points, n) -> Vector{Vector{Float64}}

Sample `n` random affine combinations for the provided `points`
"""
function n_affine_combinations(points::Vector{Vector{Float64}}, n::Int64)
    samples = Vector{Vector{Float64}}()
	for i in 1:n
        weights = randn(length(points))
        normalized_weights = weights ./ sum(weights)
        println(sum(normalized_weights))
        push!(samples, affine_combination(points, normalized_weights))
	end
    return samples
end