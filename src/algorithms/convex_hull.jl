#=
    File:
        convex_hull.jl
    Description:
        Algorithms for computing the vertices of a convex hull for a set of 2D points
=#
using LinearAlgebra
using Statistics

"""
    cross_product_2d(vec_A::AbstractVector, vec_B::AbstractVector) -> Real

Returns the 2D cross product of two vectors `vec_A` and `vec_B`
"""
cross_product_2d(vec_A::AbstractVector, vec_B::AbstractVector)::Real = (vec_A[1] * vec_B[2]) - (vec_A[2] * vec_B[1])

"""
    point_in_triangle(triangle_pts::AbstractVector{<:AbstractVector{<:Real}}, pt_P::AbstractVector{<:Real}) -> Bool

Return `true` if point `pt_x` lies inside the triangle defined by `triangle_pts`.
"""
function point_in_triangle(triangle_pts::AbstractVector{<:AbstractVector{<:Real}}, pt_x::AbstractVector{<:Real})::Bool
    pt_a, pt_b, pt_c = triangle_pts

    vec_0 = [pt_x[1] - pt_a[1], pt_x[2] - pt_a[2]]
    vec_1 = [pt_b[1] - pt_a[1], pt_b[2] - pt_a[2]]
    vec_2 = [pt_c[1] - pt_a[1], pt_c[2] - pt_a[2]]

    denom = cross_product_2d(vec_2, vec_1)
    # Handle the case of colinear points
    if denom == 0
        return false
    end

    α₃ = cross_product_2d(vec_0, vec_1) / denom
    α₂ = cross_product_2d(vec_2, vec_0) / denom
    α₁ = 1 - α₂ - α₃

    return (α₁ >= 0) && (α₂ >= 0) && (α₃ >= 0)
end

"""
    ssort_vertices(vertices::AbstractVector{<:AbstractVector{<:Real}}) -> AbstractVector{<:AbstractVector{<:Real}}
"""
function sort_vertices(vertices::AbstractVector{<:AbstractVector{<:Real}})::AbstractVector{<:AbstractVector{<:Real}}
    # Get the midpoint of the convex hull
    mean_x = mean(first.(vertices))
    mean_y = mean(last.(vertices))

    # Return the vertices sorted by angle from the midpoint
    return sort(vertices, by = v -> atan(v[2] - mean_y, v[1] - mean_x))
end

"""
    convex_hull_ipm_naive(pts::AbstractVector{<:AbstractVector{<:Real}}) -> AbstractVector{<:AbstractVector{<:Real}}

A naive implementation of the interior point method for finding the vertices of a convex hull for a set of 2D `pts` array. 
Returns the sorted vertices of the convex hull. 
"""
function convex_hull_ipm(pts::AbstractVector{<:AbstractVector{<:Real}})::AbstractVector{<:AbstractVector{<:Real}}
    exterior_pts = copy(pts)

    # The first vertex of the triangle, p_i
    for i in 1:(length(pts) - 2)
        p_i = pts[i]

        # The second vertex of the triangle, p_j
        for j in (i + 1):(length(pts) - 1)
            p_j = pts[j]

            # The third vertex of the triangle, p_k
            for k in (j + 1):length(pts)
                p_k = pts[k]
                triangle_pts = [p_i, p_j, p_k]

                # Choose a fourth point, p_l that is not p_i, p_j, p_k, or an interior point
                for l in 1:length(exterior_pts)
                    p_l = pts[l]

                    if p_l != p_i && p_l != p_j && p_l != p_k
                        if point_in_triangle(triangle_pts, p_l)
                            filter!(p -> p != p_l, exterior_pts)
                        end
                    end 
                end
            end
        end
    end
    return sort_vertices(exterior_pts)
end

"""
    angle_ij(vec_i::AbstractVector, vec_j::AbstractVector) -> Real

Calculates the angle between two vectors in 2D(clockwise positive)
"""
angle_ij(vec_i::AbstractVector, vec_j::AbstractVector)::Real = atand(norm(cross_product_2d(vec_i, vec_j)), dot(vec_i, vec_j))

"""
    convex_hull_gift_wrap(pts::AbstractVector{<:AbstractVector{<:Real}}) -> AbstractVector{<:AbstractVector{<:Real}}

An implementation of the gift wrapping method for finding the vertices of a convex hull for a set of 2D `pts` array
"""
function convex_hull_gwm(pts::AbstractVector{<:AbstractVector{<:Real}})::AbstractVector{<:AbstractVector{<:Real}}
    exterior_pts::Vector{Vector{Real}} = []

    # choose the leftmost point
    p_init = minimum(pts, dims = 1)[1]
    push!(exterior_pts, p_init)

    # start with the j unit vector
    v_i = [0, 1]
    p_i = p_init

    while true
        min_theta = 180
        p_k = [0, 0]

        for p_j in pts
            v_j = p_j - p_i
            theta_ij = angle_ij(v_i, v_j)
            
            if theta_ij < min_theta && !(theta_ij ≈ 0)
                min_theta = theta_ij
                p_k = p_j 
            end
        end
        
        # when the starting point is reached, terminate
        if p_k == p_init
            break
        end

        # add the new point (p_k) to the exterior_pts array
        push!(exterior_pts, p_k)

        # update v_i and p_i
        v_i = p_k - p_i
        p_i = p_k
    end

    return exterior_pts
end

"""
    convex_hull_graham_scan(pts::AbstractVector{<:AbstractVector{<:Real}}) -> AbstractVector{<:AbstractVector{<:Real}}

An implementation of the Graham scan method for finding the vertices of a convex hull for a set of 2D `pts` array
"""
function convex_hull_graham_scan(pts::AbstractVector{<:AbstractVector{<:Real}})::AbstractVector{<:AbstractVector{<:Real}}
    # TODO
end