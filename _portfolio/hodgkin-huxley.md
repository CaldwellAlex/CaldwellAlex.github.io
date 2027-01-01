---
title: "Hodgkin-Huxley Neuron Model"
excerpt: "A biophysically grounded simulation of action potential generation and the refractory period in the squid giant axon, using Julia."
collection: portfolio
---

### The Equations
The model follows the four classic Hodgkin-Huxley variables: the membrane potential $V$ and the gating variables $m$, $h$, and $n$. This version adds a fifth equation, so that the neuron is driven by a synapse instead of an injected current:

$$
\begin{aligned}
C_m \frac{dV}{dt} = &- \bar{g}_{Na}m^3h(V - E_{Na}) \\
&- \bar{g}_Kn^4(V - E_K) \\
&- \bar{g}_L(V - E_L) \\
&- g_{syn}(V - E_{syn})
\end{aligned}
$$

$$\frac{dg_{syn}}{dt} = -\frac{g_{syn}}{\tau_{syn}}$$

### Key Features of my Julia Implementation
* **Ion Channel Kinetics:** Voltage-dependent rate functions control how the Na⁺ and K⁺ channels open and close.
* **Synaptic Input:** Two identical excitatory inputs arrive at 10 ms and 15 ms. Each one raises the synaptic conductance, which then decays exponentially.
* **Refractory Period:** The first input triggers an action potential. The second arrives only 5 ms later, while the membrane is still recovering, and doesn't trigger another.
* **Adjustable Parameters:** When the notebook is run locally, values such as the maximal conductances ($\bar{g}$) can be edited in the code. For example, lowering $\bar{g}_{Na}$ mimics a sodium channel blocker such as TTX.

The plots show the membrane potential and the synaptic conductance over time.

## Insights Gained
Implementing this model highlighted the "all-or-nothing" nature of the action potential. The pair of inputs also shows why timing matters: the same input can trigger a spike or have little effect, depending on how recently the neuron last fired.

### Note
*This model was created using Google Gemini 3 to focus on learning and understanding the fundamentals of the Hodgkin-Huxley model, rather than the implementation details.*

<div class="simulation-container">
  <div class="simulation-toolbar">
    <span class="simulation-title"><i class="fas fa-wave-square"></i> Pluto.jl Notebook</span>
    <div class="simulation-buttons">
      <a href="{{ '/files/Hodgkin-Huxley-Model.html' | relative_url }}" target="_blank" rel="noopener noreferrer" class="btn btn--primary">
        <i class="fas fa-up-right-from-square"></i> Open Fullscreen
      </a>
      <a href="https://github.com/CaldwellAlex/CaldwellAlex.github.io/blob/master/notebooks/Hodgkin-Huxley-Model.jl" target="_blank" rel="noopener noreferrer" class="btn btn--inverse">
        <i class="fab fa-github"></i> View Julia Source
      </a>
    </div>
  </div>
  <iframe src="/files/Hodgkin-Huxley-Model.html" sandbox="allow-scripts allow-same-origin allow-downloads" class="simulation-frame"></iframe>
</div>

---
### 🤝 Let's Connect
Are you working on neural modelling or systems neuroscience? I am always looking for opportunities to collaborate or contribute to computational research. Feel free to reach out via [LinkedIn](https://www.linkedin.com/in/alexander-c-3a3660388) or [Email](mailto:hello@alexcaldwell.co.uk).