#=
    File:
        convex_hull.jl
    Description:
        TODO
=#


"""
    cross_product_2d(vec_A::AbstractVector, vec_B::AbstractVector) -> Real

Returns the 2D cross product of two vectors `vec_A` and `vec_B`
"""
function cross_product_2d(vec_A::AbstractVector, vec_B::AbstractVector)::Real
    return (vec_A[1] * vec_B[2]) - (vec_A[2] * vec_B[1])
end

"""
    point_in_triangle(triangle_pts, pt) -> Bool

Return `true` if point `pt_P` lies inside the triangle defined by `triangle_pts`.
"""
function point_in_triangle(triangle_pts::Vector{<:AbstractVector{<:Real}}, pt_P::AbstractVector{<:Real})::Bool
    pt_A, pt_B, pt_C = triangle_pts

    vec_0 = [pt_P[1] - pt_A[1], pt_P[2] - pt_A[2]]
    vec_1 = [pt_B[1] - pt_A[1], pt_B[2] - pt_A[2]]
    vec_2 = [pt_C[1] - pt_A[1], pt_C[2] - pt_A[2]]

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
    convex_hull_ipm(pts) -> Vector{Vector{Float64}}

A naive implementation of the interior point method for finding the vertices of a convex hull for a set of 2D `pts` array 
"""
function convex_hull_ipm_naive(pts::Vector{<:Vector{<:Real}})::Vector{<:AbstractVector{<:Real}}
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
                            deleteat!(exterior_pts, l)
                        end
                    end 
                end
            end
        end
    end
    return exterior_pts
end


"""
    convex_hull_graham_scan(pts)
"""
function convex_hull_graham_scan()
    # TODO
end