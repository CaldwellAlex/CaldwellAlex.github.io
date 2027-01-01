# Computational Neuroscience Models (Julia)

This directory contains Julia implementations of fundamental neuron models. The notebooks are built with Pluto.jl. When a change to a notebook reaches the `master` branch, GitHub Actions exports it to `files/`, where the portfolio pages load it.

### Models Included:
1. **Hodgkin-Huxley:** Conductance-based model of the squid giant axon, driven by synaptic input.
2. **Izhikevich:** A phenomenological model with parameter sets for 20 neuron types.
3. **Leaky Integrate-and-Fire:** The standard abstraction for large-scale simulations.

### How to Run Locally:
1. Open Julia and run `import Pkg; Pkg.add("Pluto")` to install Pluto.
2. Run `import Pluto; Pluto.run()`, and open one of the `.jl` files.
3. Wait for the notebook to load. The first run takes a few minutes, because the packages it needs are installed automatically.
