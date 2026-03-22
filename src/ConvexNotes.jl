module ConvexNotes

include("convex_hull.jl")
# Functions to export
export  convex_hull_ipm_naive, 
        convex_hull_graham_scan

include("plot_utils_2d.jl")
# Functions to export
export plot_set_and_points
# Structs to export
export  SetPlotConfig,
        PointsPlotConfig
        
end