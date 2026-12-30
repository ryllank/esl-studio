<section id="tutorial-06" class="tutorial" markdown="1">
# A Case Study

The aim of the following Case Study is to consolidate and expand what you have
learnt in the previous sections.

## Satellite Roll-Axis Control

### Description of system

A three-axis-oriented solar experiment package is to be mounted onto a manned
orbiting spacecraft. The package would include, among other things, a 14-inch
telescope, together with still-picture and television cameras. A control system
is required to point the satellite to the sun, which has a diameter of about 20
arc-minutes. It is also required to point the satellite to a position off the
sun but within observation of the sun's corona; consequently, the control
system should be capable of positioning a displacement of one degree from the
centre of the sun. On account of the limitations of the cameras, the position
must be held within 60 arc-seconds with a jitter rate of less than one
arc-minute per minute of time. This problem was described by Y Chu in his book
'Digital Simulation of Continuous Systems', McGraw-Hill, 1969.

In this presentation only the control of the roll-axis is considered 
([Figure 42](#figure_42)) which is controlled through a position servo-loop. A
high grade rate-integrating gyro is chosen for measuring attitude position, and
a dc direct drive torque motor for control actuation. A maximum roll excursion
of 7.5 arc-minutes in 15 time-minutes is required. This could be met by using a
gyro with a drift of no more than 7.5/15, or 0.5 arc-second per second of time,
and by choosing a proper loop gain such that the transient position errors are
kept below one arc-minute. Also a maximum roll-rate of one arc-minute per
minute of time is required throughout the 15-minute observation period. This
could be met by the correct selection of the torque motor and the loop gain.

<span id="figure_42"></span>Figure 42 - Satellite Roll-Axis control system

![](images/figure_42.png)

### Mathematical Model

The system is adequately described by the block diagram of 
[Figure 42](#figure_42). Alternatively, in terms of differential and algebraic
equations, it can be described in the following manner:

As shown in the block diagram, the gyro error Xe is:

Xe = Xc - X

where X is the orientation angle of the roll-axis and Xc the demand angle, and
the transfer function of the gyro:

Y' = (K1\*Xe - Y)/T1

where Y is the output voltage of the rate-integrating gyro. The output of the
gyro is ac-amplified and demodulated. The transfer function of the demodulation
is described by:

Z' = (K2\*Y - Z)/T2

where Z is the output of the demodulator.

The output of the demodulator is then compensated by a lead-lag network and
amplified to drive the torque motor. The transfer function of the combination
of the compensator network and the amplifier is given by:

V' = (K3\*Z + alpha\*T3\*K3\*Z' - V)/T3

where V is the output from the amplifier. The torque Tm from the torque motor
has a saturation characteristic as shown in the block diagram 
[Figure 42](#figure_42)

The dynamics of the satellite about the roll-axis is approximated by:

Ta = I\*X''

where I is the moment of inertia of the satellite about the roll-axis and Ta is
the torque available to overcome the inertia torque. The characteristic of the
friction torque Tf is also shown in [Figure 42](#figure_42), where Ts is the
static friction torque and Tc the Coulomb friction torque. Both Ts and Tc are
assumed constant. The effect of the speed and the motor torque Tm on the
friction torque Tf can be described in the following manner:

- When X' = 0 and \|Tm\| &lt;= Ts, Tf = Tm (the friction torque exactly
  counters the motor torque, therefore the motor remains stationary)
- When X' = 0 and \|Tm\| &gt; Ts, Tf = sign(Tm)\*Tc (the motor will begin to
  move and the friction torque reduces to the Coulomb torque in a direction as
  to oppose motion)
- When X' &lt;&gt; 0, Tf = sign(X')\*Tc (the friction remains equal to the
  Coulomb torque)

The available torque is given by the difference between the motor torque and
the friction torque

Ta = Tm – Tf.

### ESL Simulation

There are several ways in which the system can be programmed in ESL:

- As an ESL-Studio diagram.
- As an ESL program using the *TRANSFER* statement to represent the linear
  components.
- As an ESL program in terms of the differential equations presented above.
- As a combination of the above, that is, model part of the system as an ESL
  submodel.

In the case of the ESL-Studio diagram, you will need to use the *Limiter* and
*Friction* simulation elements from the *Library (Nonlinear)&gt;Limiters* and
*Misc* Element pane for the torque motor and friction torque blocks.

In the case of an ESL program, you will need to use the standard library
*Limit* and *Coulomb* submodels to represent the torque motor and friction
torque blocks. Remember to include the following statements at the start of the
study:

	INCLUDE "coulomb";
	INCLUDE "limit";

The values of the various parameters are given in the following table:

|               |           |                  |
|---------------|-----------|------------------|
| **Parameter** | **Value** | **Units**        |
| K1            | 15.0      | V/rad            |
| K2            | 1000.0    | V/V              |
| K3            | 0.1       | V/V              |
| K4            | 1.356     | Nm/V             |
| max_torque    | 1.356     | Nm               |
| I             | 271.2     | kg m<sup>2</sup> |
| T1            | 0.006     | s                |
| T2            | 0.01      | s                |
| T3            | 0.0555    | s                |
| alpha         | 10.0      |                  |
| Ts            | 0.2712    | Nm               |
| Tc            | 0.1356    | Nm               |

### Objective

The primary objective is to obtain a plot of the satellite position, X, for a
step demand input, Xc, of 1800.0 arc-seconds and numerical values for the final
position achieved and the error (expressed in arc-seconds). Other plots of
interest are: satellite angular velocity, X’, motor torque, Tm, friction
torque, Tf and available torque, Ta.

**Notes**

- In an ESL-Studio Transfer Function element, a coefficient of “s” can only be
  a single entity (a Number, Constant, Variable or Parameter). Hence, in the
  third Transfer Function in the forward path the term *αͳ*<sub>*3*</sub>*s*
  could be represented as *aT3\*s* where *aT3* is a Parameter set to the value
  of *α × ͳ*<sub>*3*</sub>.
- The ESL-Studio *Friction* simulation element requires both velocity (X’) and
  applied torque (Tm) as inputs.
- To convert arc-seconds to radians, multiply by π/(180×3600). π may be
  calculated using: PI := 4.0\*ATAN(1.0) in, for example, the INITIAL region of
  an ESL program.
- You should find values of TFIN = 5.0, CINT = 0.1 and ALGO = RK5 suitable.
- An ESL solution to this problem will be found in the …\esl\examples directory
  (rollax.esl).
- An ESL-Studio solution to this problem will be found in the
  …\esl-studio\examples directory (roll_axis.eslstudio).
</section>
