---
title: "Leaky Integrate-and-Fire Neuron Model"
excerpt: "Simulating the fundamental unit of large-scale spiking neural networks (SNNs)."
collection: portfolio
---

## The Power of Simplification
The Leaky Integrate-and-Fire (LIF) model is the "workhorse" of theoretical neuroscience. By ignoring the specific shape of the action potential and focusing on the timing of the "spike," we can simulate thousands of interacting neurons simultaneously.

### The Physics
The neuron is modelled as a simple $RC$ circuit where the membrane is a capacitor ($C$) in parallel with a resistor ($R$):

$$\tau_m \frac{dV}{dt} = -(V - V_{rest}) + R I(t)$$

When $V$ reaches a threshold $V_{th}$, a spike is recorded, and $V$ is reset to $V_{reset}$ for a refractory period.



### Implementation Highlights
* **Threshold Logic:** The discontinuous "reset" event is handled directly in Julia, and the time of every spike is recorded.
* **Current Injection:** A constant 4 nA input is applied from about 20 ms to 80 ms. The neuron fires five regular spikes in response, 11.8 ms apart.
* **Refractory Period:** After each spike, the neuron ignores its input for 5 ms, which limits how quickly it can fire.
* **Next Step:** I hope to use this neuron as a building block for future work in Spiking Neural Networks (SNNs).

### What I Notice in the Graph
When I look at the graph, I notice consistent tonic firing followed by deliberate absolute refractory periods. I also notice a small bump at the end that doesn't reach threshold to spike, as there wasn't enough time to integrate the current.

## Why it Matters
In Theoretical Neuroscience, we often care more about the *information* carried by spike timing than the biophysics of the channel. The LIF model is the essential tool for studying neural coding and population dynamics.

While the Hodgkin-Huxley model is a beautiful masterpiece of biology, the LIF model is the engineer's best friend. It's the 'spherical cow' of neuroscience—simplified, but incredibly useful.

---
### Note
*This model was created using Google Gemini 3 to focus on learning and understanding the fundamentals of the Leaky Integrate-and-Fire model, rather than the implementation details.*

---
<div class="simulation-container">
  <div class="simulation-toolbar">
    <span class="simulation-title"><i class="fas fa-chart-line"></i> Pluto.jl Notebook</span>
    <div class="simulation-buttons">
      <a href="{{ '/files/Leaky-Integrate-Fire-Model.html' | relative_url }}" target="_blank" rel="noopener noreferrer" class="btn btn--primary">
        <i class="fas fa-up-right-from-square"></i> Open Fullscreen
      </a>
      <a href="https://github.com/CaldwellAlex/CaldwellAlex.github.io/blob/master/notebooks/Leaky-Integrate-Fire-Model.jl" target="_blank" rel="noopener noreferrer" class="btn btn--inverse">
        <i class="fab fa-github"></i> View Julia Source
      </a>
    </div>
  </div>
  <iframe src="/files/Leaky-Integrate-Fire-Model.html" sandbox="allow-scripts allow-same-origin allow-downloads" class="simulation-frame"></iframe>
</div>

---
### 🤝 Let's Connect
Are you working on neural modelling or systems neuroscience? I am always looking for opportunities to collaborate or contribute to computational research. Feel free to reach out via [LinkedIn](https://www.linkedin.com/in/alexander-c-3a3660388) or [Email](mailto:hello@alexcaldwell.co.uk).