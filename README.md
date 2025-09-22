# phased array: uniform linear array
This repository contains MATLAB codes that demonstrate different applications of a Uniform Linear Array (ULA), including beam steering to a desired direction and null steering.

First, let’s understand what a ULA is. Suppose you have a single isotropic antenna (an antenna whose power is distributed equally in all directions). If you arrange multiple such antennas in a line and feed them with sinusoids that have no phase shift relative to each other, the power distribution in different directions changes. In other words, the array now focuses the power in a particular direction (which is 90 degree in this example without any progressive phase shift) <br>
like what you see in below image, when we use this antennas together, the power won't be equally distributed anymore :
<p align="center">
  <img src="images/no_progressive_phae_shift.png" alt="90 Degree Beam" width="400">
</p>
In this project, our approach is to start with a simple code and gradually increase the complexity to demonstrate more advanced scenarios while investigating the physics behind the codes.




