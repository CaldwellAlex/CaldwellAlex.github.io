---
title: "Izhikevich Neuron Model"
excerpt: "A library of 20 neuron types, simulated with a computationally efficient dynamical system."
collection: portfolio
---

## The Diversity of Firing
The Izhikevich model is a powerful "phenomenological" model. It doesn't aim to simulate every ion channel; instead, it uses a simplified system of two differential equations to replicate the *behaviour* of many different types of neuron.

### The Dynamics
The model is defined by:

$$v' = 0.04v^2 + 5v + 140 - u + I$$

$$u' = a(bv - u)$$

Where $v$ represents the membrane potential and $u$ is a recovery variable providing negative feedback.



### Implementation Highlights
* **Parameter Library:** The notebook includes parameter sets for 20 neuron types (Tonic Spiking, Tonic Bursting, Spike Latency, etc.), based on Izhikevich's 2004 paper.
* **Time Plots:** The membrane potential $v$ is plotted with the input current, above the recovery variable $u$, so that the two can be compared over time.
* **Adjustable Input:** When the notebook is run locally in Pluto.jl, a dropdown changes the neuron type, and sliders change the strength, start, and duration of the input current.

The version on this page is a snapshot showing Tonic Bursting, so its dropdown and sliders won't update the plots. Some neuron types also need a particular input to show their characteristic pattern, such as a negative current for a Rebound Spike.

## Why it Matters
This model bridges the gap between the biorealistic (Hodgkin-Huxley) and the abstract (LIF). It's a popular choice for large-scale simulations that need biological variety without the computational cost of conductance-based models.

---
### Note
*This model was created using Google Gemini 3 to focus on learning and understanding the fundamentals of the Izhikevich model, rather than the implementation details.*

<div class="simulation-container">
  <div class="simulation-toolbar">
    <span class="simulation-title"><i class="fas fa-brain"></i> Pluto.jl Notebook</span>
    <div class="simulation-buttons">
      <a href="{{ '/files/Izhikevich-Model.html' | relative_url }}" target="_blank" rel="noopener noreferrer" class="btn btn--primary">
        <i class="fas fa-up-right-from-square"></i> Open Fullscreen
      </a>
      <a href="https://github.com/CaldwellAlex/CaldwellAlex.github.io/blob/master/notebooks/Izhikevich-Model.jl" target="_blank" rel="noopener noreferrer" class="btn btn--inverse">
        <i class="fab fa-github"></i> View Julia Source
      </a>
    </div>
  </div>
  <iframe src="/files/Izhikevich-Model.html" sandbox="allow-scripts allow-same-origin allow-downloads" class="simulation-frame"></iframe>
</div>

---
### 🤝 Let's Connect
Are you working on neural modelling or systems neuroscience? I am always looking for opportunities to collaborate or contribute to computational research. Feel free to reach out via [LinkedIn](https://www.linkedin.com/in/alexander-c-3a3660388) or [Email](mailto:hello@alexcaldwell.co.uk).