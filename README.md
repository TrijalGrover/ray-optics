# Ray Optics Simulation

A Luau program that simulates ray optics.

## Overview

This project simulates ray optics in Luau. It incorporates propagation, reflection, total internal reflection and refraction of light using Snell's law in its vector form. It also converts the wavelength of light into its corresponding colour using the Bruton algorithm.

This project was developed using the Roblox API, which provides a 3D rendering engine for viewing the simulation.

## Features

- Propagation of light
- Reflection of light
- Refraction of light using Snell's law in its vector form
- Total internal reflection of light
- Wavelength to colour conversion using the Bruton algorithm

## Known Limitations

This project was a lot more ambitious than my previous projects. It's much more complex, and as a result, has a few limitations, partly due to my current programming abilities, mathematical knowledge and some engine quirks. Listed below are the known limitations of the program:

- Total internal reflection and refraction may behave unexpectedly with complex geometry
- The speed of light may not return to $c$ when light transitions back into vacuum. This is due to limitations in how the program represents media
- Refraction when exiting an optical medium is not reliably supported due to limitations in the engine's raycasting system
- The program may fail to keep track of some media that light propagates through

## Theory

### Propagation of Light

The speed of light in a vacuum ($c$) is 299,792,458 $ms^{-1}$. The speed of light in a medium with refractive index $n$ is given by the formula:

$$
v = \frac{c}{n}
$$

where $v$ is the speed of light in that medium.

> [!NOTE]
> The program uses a speed of light which is scaled down by a factor of $10^7$ so that the propagation of light is visible during the simulation.

---

### Law of Reflection

According to the law of reflection, the angle of incidence with respect to the normal to the surface at the point of incidence is equal to the angle of reflection with respect to the same normal. This relationship is represented as:

$$
\angle i = \angle r
$$

where $\angle i$ is the angle of incidence and $\angle r$ is the angle of reflection.

<p align="center">
  <img src="images/reflection.png" alt="diagram">
</p>

---

### Law of Refraction

Refraction is the phenomenon of bending of light as it passes obliquely from one medium to another. It is governed by Snell’s law, which states the following:

<table>
  <tr>
    <td>
      The ratio of the sine of the angle of incidence to the sine of the angle of refraction is a constant for a given pair of optical media and the wavelength of light.
    </td>
  </tr>
</table>

This gives us the relationship:

$$
\frac{\sin i}{\sin r} = \frac{n_2}{n_1}
$$

where $\angle i$ is the angle of incidence, $\angle r$ is the angle of refraction, $n_1$ is the refractive index of the first medium and $n_2$ is the refractive index of the second medium.

<p align="center">
  <img src="images/refraction.png" alt="diagram">
</p>

---

### Total Internal Reflection

Total internal reflection occurs when light propagates from an optically denser medium to an optically rarer medium, provided that the angle of incidence at the interface is greater than the critical angle $\angle i_c$ for the pair of media.

At the critical angle, the refracted ray skims along the interface, i.e., the angle of refraction is $90^\circ$ with respect to the normal at the point of incidence.

We know that Snell's law states:

$$
\frac{\sin i}{\sin r} = \frac{n_2}{n_1}
$$

At the critical angle, the angle of incidence is $\angle i_c$ and the angle of refraction is $90^\circ$. So, we get:

$$
\frac{\sin i_c}{\sin 90^\circ} = \frac{n_2}{n_1}
$$

Since $\sin 90^\circ = 1$, we get the following expression:

$$
\sin i_c = \frac{n_2}{n_1} \Rightarrow i_c = \sin^{-1} \left( \frac{n_2}{n_1} \right)
$$

<p align="center">
  <img src="images/tir.png" alt="diagram">
</p>

> [!NOTE]
> For total internal reflection to take place, $n_1 > n_2$.

---

### Vector Form of Snell's Law

The direction of a refracted ray can be calculated by using the vector form of Snell's law, written below:

$$
\hat{r} =  \mu\hat{i} + (\mu c_{1} - \sqrt{1-\mu^2 (1 - c^{2}_{1})})\hat{n}
$$

where:
- $\hat{r}$ is the unit vector along the direction of the refracted ray
- $\hat{i}$ is the unit vector along the direction of the incident ray
- $\hat{n}$ is the unit vector representing the normal at the point of incidence. It is directed away from the incident ray
- $\mu$ is equal to the ratio of the refractive indices $n_1$ and $n_2$, i.e., $\mu$ = $\frac{n_1}{n_2}$
- $c_1$ = $-\hat{n}\cdot \hat{i}$

If the term within the square root in the equation is negative (i.e., if $1-\mu^2 (1 - c^{2}_{1}) < 0$), then total internal reflection will take place instead of refraction.

## Demonstration

### Reflection of Light

<p align="center">
  <img src="images/gif4.gif" alt="demo">
</p>

---

### Refraction of Light

<p align="center">
  <img src="images/gif5.gif" alt="demo">
</p>

---

### Total Internal Reflection

<p align="center">
  <img src="images/gif7.gif" alt="demo">
</p>
