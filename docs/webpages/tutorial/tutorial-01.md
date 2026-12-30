<section id="tutorial-01" class="tutorial" markdown="1">
# Introduction

This tutorial is an introductory guide to developing ESL applications, and in
particular using ESL-Studio, by taking you through the step by step development
of a simple example.

ESL is a powerful and flexible software tool used to simulate complex dynamic
systems. It comprises the simulation language itself (ESL) and its interactive
development environment (ESL-Studio).

This tutorial is not intended to be an exhaustive reference manual for ESL.
Rather it aims to introduce the main features of the software through a series
of exercises and provide enough information to get you started using both
ESL-Studio and the ESL language. Detailed information on all topics introduced
will be found in the on-line 
[*ESL Documents*](https://www.isimsimulation.com/documents/) and the
[*ESL-Studio webpages*](https://ryllank.github.io/esl-studio/) which you are
encouraged to consult at each stage.

## The ESL Language

ESL was originally written to meet the simulation requirements of the European
Space Agency. It is a general-purpose Continuous System Simulation Language
(CSSL) with discrete event capabilities and may be applied in any field where
dynamic systems are to be studied.

The main characteristics of ESL are:

- Provision of an Interpreter for fast program development, and a Translator
  (providing C++ or Fortran code) for efficient production runs.
- A well-defined lexical structure.
- Separate program units may be used to describe the system and the experiment
  to be performed on it.
- Modular model concepts in the form of submodels to define independent parts
  of the system within a hierarchical structure.
- Parallel processor segmentation concepts to enable models to be partitioned
  into segments and executed concurrently in a multiple-processor environment.
- Techniques for the accurate description and detection of discontinuities.
- Steady state finding and linearization facilities.
- Full matrix/vector operations.
- Derivative notation, integral notation and transfer function notation for
  describing differential equations.
- Comprehensive run-time and post-run graphical display of results.
- Automatic ordering of the model definition equations.
- Eight numerical integration algorithms including three stiff methods.
- Extensive diagnostic checks during compilation to determine model
  "correctness".
- C++, C or FORTRAN routines may be incorporated into a simulation that has
  been created through the translator route.
- ESL segments may be run embedded in a non-ESL C++ or FORTRTAN main program.
- Facilities to dynamically communicate with other program modules via FORTRAN
  common blocks or C++ structures.
- Full range of standard procedural facilities including file and character
  handling.
- Extensive library of ESL submodels which may be incorporated into user
  programs.

## ESL-Studio

ESL-Studio is an integrated development environment for creating ESL
simulations using block diagrams and ESL source code. It may be used with
either ESL-Pro or ESL-Lite.

!!!note
	This document relates to ESL-Studio v1.2.0.30 (released with ESL v8.3.0).
	For the latest version visit the 
	[*ESL-Studio webpages at https://ryllank.github.io/esl-studio/*](https://ryllank.github.io/esl-studio/).

Using ESL-Studio's graphical user interface you can manage each stage of the
simulation activity.

ESL-Studio provides the following facilities:

- Multi-window graphical block diagram editor for model construction.
- Inclusion of ESL coded submodels where appropriate.
- Interactive control of simulation execution (via the ESL-SEC program) with
  run-time graph plotting.
- Display manager with post-run graph plotting (via the ESL-Displays program).
- Sophisticated profile features allow themes for diagram appearance and for
  standard and library simulation entities.

ESL-Studio includes a graphical editor for block diagram style model
descriptions, while allowing textual ESL code to be used where appropriate (for
example, to describe highly non-linear elements). You select standard
simulation elements and interconnect them on a block diagram to build up the
simulation description. ESL submodels can be created and included in a diagram
through a special submodel element.

Once you have created a simulation program (graphically, textually or a
combination of both), compilation is initiated from ESL-Studio. You may then
execute the compiled program immediately through an interpreter, or, for
ESL-Pro, you have the option to further translate it to C++ or FORTRAN. The
resulting executable program may then be run from ESL-Studio. In either case,
execution is managed by the ESL-SEC (Simulation Execution and Control) program
which provides run-time control of the simulation. You have access to all
program variables and parameters from the ESL-SEC program. This includes
simulation parameters such as the communication interval, final simulation
time, choice of integration algorithm and error tolerances. All variables and
parameters can be set and changed dynamically. You can specify graphical and
tabulated output on your block diagram using special simulation display
elements or alternatively from a versatile display manager window. You can log
all run time commands and output specifications to a driver file
that can be used later to repeat simulation scenarios.
</section>
