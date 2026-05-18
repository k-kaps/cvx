# Experiments

This directory contains some small notebooks for experimenting with the algorithms and concepts implemented in the `ConvexNotes` package. All experiments are in [Pluto](https://plutojl.org/en/docs/) notebooks, and can be run with the following instructions in the Julia REPL:

```julia-repl
julia> ;cd <path-to-cvx>
julia> ]activate .
julia> using Pluto
julia> Pluto.run(workspace_use_distributed=false)
```
The `workspace_use_distributed=false` ensures that the top level `ConvexNotes` environment is used correctly and there are no missing package issues.