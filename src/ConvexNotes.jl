module ConvexNotes

#=
Algorithms

    Description:
        My implementations of some important algorithms

    Files:
        `convex_hull.jl` :  For computing the vertices of a convex hull for a set of points in 2D    
=#
include("algorithms/convex_hull.jl")
export  convex_hull_ipm, 
        convex_hull_gift_wrap,
        convex_hull_graham_scan

#=
Visualization

    Description:
        Functions and other utilites helful for plotting in 2D and 3D

    Files:
        `plot_utils_2d.jl` : For 2D plotting
        `plot_utils_3d.jl` : For 3D plotting (TODO)         
=#
include("visualization/plot_utils_2d.jl")
export  plot_set_and_points,
        SetStyle,
        PointsStyle
        
end