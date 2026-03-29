# Experiments

This directory contains some small notebooks for experimenting with the algorithms implemented in the `ConvexNotes` package. All notebooks are [Pluto](https://plutojl.org/en/docs/) notebooks, which can be run as follows. This ensures that the top level `ConvexNotes` environment is used correctly (and there are no missing package issues).

```julia-repl
julia> using Pluto
julia> Pluto.run(workspace_use_distributed=false)
```