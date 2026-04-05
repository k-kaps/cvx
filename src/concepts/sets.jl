#=
    File:
        sets.jl
    Description:
        Functions for computing the affine and convex sets.
=#
using Random

"""
    affine_combination(points, weights) -> pt

Checks and returns the affine combination for a set of `points` with the passed `weights`
"""
function affine_combination(points::Vector{Vector{Float64}}, weights::Vector{Float64})
    # The number of weights should match the number of points
    @assert length(points) == length(weights)
    # The sum of all the weights must be 1
    @assert isapprox(sum(weights), 1.0)

    weighted_vec = weights .* points
    pt = sum(weighted_vec)

    return pt
end

"""
    convex_combination(points, weights) -> pt

Checks and returns the convex combination for a set of `points` with the passed `weights`
"""
function convex_combination(points::Vector{Vector{Float64}}, weights::Vector{Float64})
    # All weights must be more than 0
    for weight in weights
        @assert weight > 0
    end

    return affine_combination(points, weights)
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
        push!(samples, affine_combination(points, normalized_weights))
	end
    return samples
end

"""
	n_affine_combinations(points, n) -> Vector{Vector{Float64}}

Sample `n` random affine combinations for the provided `points`
"""
function n_convex_combinations(points::Vector{Vector{Float64}}, n::Int64)
    samples = Vector{Vector{Float64}}()
	for i in 1:n
        weights = rand(length(points))
        normalized_weights = weights ./ sum(weights)
        push!(samples, convex_combination(points, normalized_weights))
    end
    return samples
end