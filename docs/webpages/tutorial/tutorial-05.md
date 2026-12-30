<section id="tutorial-05" class="tutorial" markdown="1">
# The ESL Language

The heart of an ESL simulation is the actual ESL program. The ESL language is
extensive and is described in detail in the on-line
[*documentation*](https://www.isimsimulation.com/documents/). In this section
you will be introduced to the main features of the language through examples.

An extensive set of ESL examples will be found in the ESL installation
*…esl\examples* directory, some of which are referred to in this document. It
is suggested that you copy these examples to a suitable working directory.

## Program Structure

A standard ESL program is termed a Study and contains several different kinds
of program module, as shown below:

<pre markdown="1">
<code><b>Study</b>

  &lt;packages&gt;
  &lt;procedures&gt;
  &lt;submodels&gt;
  &lt;model&gt;
  &lt;experiment&gt;

<b>End_study</b></code>
</pre>

A study normally contains a single model and experiment and, optionally, one or
more packages, procedures and submodels. Packages, procedures and submodels can
appear in any order, provided each is defined before it is referenced.

For more advanced use, a study may contain more than one model but only one can
be executing at any time. Models and submodels may be omitted entirely, in
which case the study becomes a purely procedural program.

### Packages

Packages provide a way of sharing data (variables, constants and parameters)
between program modules. Named packages are referenced from a program module
through the *Use* statement. Packages are also used to identify externally
accessible data for embedded ESL programs.

### Procedures

Procedures are static program modules containing purely procedural code where
inputs and outputs are passed through an argument list. An alternative form,
which may be included in expressions, is a function version which returns a
single data value.

### Submodels

Submodels are dynamic program modules containing modelling code (including
differential equations). Submodels allow a large system to be modelled in a
hierarchical manner. A single generic submodel may be instantiated any number
of times to represent specific components of the system. ESL provides a
standard library of common submodels. Submodels are called from the *dynamic*
region of the model or other submodels.

### Model

The model is the top-level program module containing modelling code. A simple
system may require a model only; a more complex system will include several
layers of submodels below the model.

### Experiment

The experiment contains procedural code that defines how the model is to be
run. It may be very simple - just calling for a single run of the model, or
more complicated, perhaps involving several runs of the model with different
parameter values.

## Model and Submodel Structure

An ESL Model is divided into several regions identified by a keyword. The
general structure is shown below:

	Model<name><argument list>;

	 <declarations>

	 Initial

	   <initialisation code>

	 Dynamic

	   <modelling code>

	   Step

	     <integration step code, e.g. plotting>

	   Communication

	     <communication point code, e.g. tabulation>

	 Terminal

	   <end of run code>

	End <name>;

!!!note
	Only the Dynamic region is mandatory (the Initial and Terminal regions and
	the Step and Communication sub-regions of the Dynamic region are optional).

The structure of a Submodel is identical to the model except that there is no
Terminal region.

The purpose of each of the regions is described in the following sections.

### Model Statement

This statement declares the name of the model and may include an optional
argument list.

Example:

	My_model(Real:out1, out2 := Real:in1, In2);

The “`:=`” symbol separates the output arguments from the input arguments
(output arguments appearing first). The input arguments (if present) are values
that are passed to the model from the experiment once only *before* the model
is executed; the output arguments (if present) are values passed back to the
experiment at the *end,* when the model terminates.

### Initial Region

This is where any calculations and assignments are carried out before a
simulation run takes place. In particular, it is where state variables are
normally initialised.

Example:

	Par1 := Par2 + Par3;
	x  := 0.0;
	x’ := 1.0;

Here *Par1* may be a parameter whose value depends on *Par2* and *Par3*; *x*
and *x’* are state variables.

!!!note
	An alternative way of initializing state variables (or any variables) is in
	their declaration.

### Dynamic Region

The dynamic region is where the differential and algebraic equations that
describe the dynamics of the system go. The main difference between the dynamic
region of the model and other regions is that the dynamic region code is
*declarative* whereas in other regions the code is *imperative*. Statements in
the dynamic region describe dynamic relationships between model variables and
are deemed to be executed concurrently or in parallel. Consequently, the order
in which such statements are presented in the dynamic region is immaterial –
statements can be grouped logically, in the way which best describes the system
being simulated.

Of course, during execution, the dynamic region statements must be executed in
a particular order as the solution is advanced step by step. This is taken care
of by the ESL compiler which automatically sorts the statements into an
executable order. Because of the nature of the dynamic region, certain rules
apply, for example, a model variable may be assigned a value at *one point*
only – otherwise you would be trying to assign multiple values to the variable
simultaneously. Similarly, all state variables must be correctly initialised.
(The ESL compiler ensures that these rules, and others, are obeyed).

!!!note
	In some rare cases you may want to ensure that the dynamic region
	statements are executed in precisely the order in which you have presented
	them, for instance for reasons of numerical accuracy. In such cases, the
	automatic sorting function can be overruled by the inclusion of a NOSORT
	statement in the code following the model statement.

Examples of dynamic region statements:

	X’’ := -k*x’ – x + 1;

	Deriv := x1’ + x2’;

	y := INTEG( 0.0, Eps*x + 3.2 );

	z := TRANSFER( K(s+1)/(s**2 + 2*s +1) )*w;

The first statement is a natural way of writing a differential equation. Here
it is a second order equation, but it could be first order or higher order –
the limit is that the total length of the variable name plus primes (‘) must
not exceed 28 characters (so you could define a 27<sup>th</sup> order
differential equation in x – if you really wanted!) The second statement is
just an algebraic assignment. The third statement is an integral equation using
the library submodel INTEG. The fourth statement specifies a transfer function
(see the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf)
for details of this).

### Step Region

The step region code is executed at the end of every integration step.
Typically Plot or Prepare statements would be placed here to maximize the
output and produce smooth graphs. The integration step-size is determined by
the reserved variables CINT and NSTEP. CINT specifies the communication
interval (see next section); NSTEP specifies the *minimum* number of
integration step to be taken in each communication interval. The *maximum*
integration step-size is therefore given by CINT/NSTEP.

!!!note
	If you are using a variable-step integration algorithm such as RK5, the
	actual step-length will be determined by the algorithm to satisfy the error
	criteria. However, the step-size will not exceed CINT/NSTEP. For fixed-step
	integration algorithms such as RK2 and RK4, the step-size will normally be
	CINT/NSTEP. The exception to this is when the integration must negotiate
	discontinuities (see the [Advanced Features](tutorial-07.md) section).

### Communication Region

The communication region code is executed at regularly spaced communication
intervals, as specified by the reserved variable CINT. This is a good place for
numeric or tabulated output, as produced by the Tabulate statement.

### Terminal Region

The terminal region contains code that is executed when the simulation run
terminates, that is when *T &gt;= Tfin* or some other terminate condition. It
is intended for any calculations that must be carried out at the end of a run.
The Terminal region is only allowed in a model.

### Simulation Parameters

The simulation parameters, which control a simulation run, are defined in a
special *Reserved* package which is always visible in models, submodels and the
experiment. If you need access to any simulation parameters a Procedure, simply
include a *Use Reserved* statement. The simulation parameters, with their
default values are:

- `TSTART (0.0)   ` - initial value of T at start of run
- `TFIN (10.0)    ` - final value of T at end-of-run
- `CINT (1.0)     ` - communication interval
- `DISERR (0.0001)` - discontinuity detection error tolerance
- `INTERR (0.001) ` - integration error tolerance
- `ALGO (1 or RK5)` - integration algorithm
- `NSTEP (1)      ` - number of integration steps in CINT

*Algo* can be specified by assigning one of the following numeric constants:

- `RK5 (1)        ` - fifth-order variable-step integration
- `RK4 (2)        ` - fourth-order Runge-Kutta integration
- `RK2 (3)        ` - second-order Runge-kutta integration
- `STIFF2 (4)     ` - second-order stiff integration
- `GEAR1 (5)      ` - Gear's variable-step stiff integration
- `GEAR2 (6)      ` - Gear's method with diagonal Jacobean
- `ADAMS (7)      ` - Adams predictor-corrector integration
- `RK1 (8)        ` - Euler first order integration

- `LIN1 (21)      ` - Newton-Raphson Linearization routine
- `LIN2 (22)      ` - Simplex Linearization routine.

The last two constants *LIN1* and *LIN2* are used with the steady-state
function *Trim*. There are in addition one or two special reserved parameters,
described in the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf),
providing information about the state of a run.

## Program Example

The following example includes all of the program modules introduced above. It
is very similar to the example that was used to illustrate graphical model
construction. The code is explained in the following notes.

	01 Study
	02   Include "Integ";
	03   Package SystemParameters;
	04 -- Parameters of system
	05     Real:A, B;
	06   End SystemParameters;

	07   Procedure ErrorSquared(Real:ActualValue,DemandValue)Return Real;
	08 -- Function procedure - calculates square of error
	09     Real: Value;
	10     Value := (ActualValue - DemandValue)**2;
	11     Return Value;
	12   End ErrorSquared;

	13   Submodel PIController(Real: y := Real: Gain, Ti, x);
	14 -- Proportional plus integral controller submodel
	15       Real: Intx;
	16     Initial
	17       Intx := 0.0;
	18     Dynamic
	19       Intx' := x;
	20       y := Gain*(Intx/Ti + x);
	21   End PIController;

	22   Submodel System(Real: output := Real: Input);
	23 -- Second order system submodel
	24     Use SystemParameters;
	25     Dynamic
	26       output := Transfer(A/(s**2 + B*s + A))*Input;
	27   End System;

	28   Model ControlSystem(Real: Cost := Real: Gain, Ti);
	29 -- Top-level model
	30     Real:Demand, Response, Error, ActuationSignal, FeedbackSignal;
	31     Initial
	32       Demand := 1.0;
	33     Dynamic
	34       Error := Demand - FeedbackSignal;
	35       ActuationSignal := PIController(Gain, Ti, Error);
	36       Response := System(ActuationSignal);
	37       FeedbackSignal := Transfer(1/(0.1*s + 1))*Response;
	38       Cost := Integ(0.0, ErrorSquared(Response, Demand));
	39     Step
	40       Plot "Control System", t, Demand, [Response], 0,Tfin,0,2;
	41     Prepare " ",t,Demand,Response,ActuationSignal,FeedbackSignal;
	42   End ControlSystem;

	43 -- Experiment
	44   Use SystemParameters;
	45   Real: Gain, Ti, Cost;
	46 -- Set system parameters
	47   A := 100.0;
	48   B := 10.0;
	49 -- Set simulation parameters
	50   Tfin := 5.0;
	51   Cint := 0.5;
	52   Nstep := 5;
	53 -- Call model from loop
	54   Loop
	55     Read Gain, Ti;
	56     Terminate Gain = 0.0;
	57     ControlSystem(Cost := Gain, Ti);
	58     Print "Cost = ", Cost;
	59   End_Loop;
	60   Clear_Screen;
	61 End_Study

- line 1 - Study statement – start of ESL program
- line 2 - include the ESL library submodel Integ
- lines 3-6 - defines a package defining system parameters
- lines 7-12 - defines a function procedure which returns a Real value
- lines 13-21 - defines a submodel for a PI controller
- line 19 - example of a differential equation
- lines 22-27 - defines a submodel for the system
- line 24 - Use statement giving access to the system parameters
- line 26 - Transfer statement describes the system transfer function
- lines 28-42 - defines the model
- lines 35, 36 and 38 - submodel calls
- line 40 - Plot statement to generate a run-time plot
- line 41 - Prepare statement to save data for post-run plotting
- lines 44-60 - defines the experiment
- line 61 - End_study statement – end of ESL program

The procedure ErrorSquared simply calculates the square of the difference
between its two arguments and returns the value. This is an example of a
function style procedure. The function appears in the expression in line 38.

Submodel PIController implements a simple proportional plus integral
controller. Note the state variable *Intx* defined by the differential equation
in the Dynamic region (line 19) is initialised in the Initial region (line 17).
All state variables must be properly initialised.

Submodel System models the system being controlled. In this case the dynamics
of the system are specified as a transfer function in an ESL Transfer statement
(line 26). The state variables implied by the transfer function are
automatically initialised to zero. (See the 
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf)
for how to initialise transfer function variables to non-zero values).

The Model ControlSystem is the high-level program module, which defines the
interconnections between the submodels. Line 38 is a call to the standard
library submodel Integ (specified by the include statement - line2), used to
calculate the cost function. The step region includes statements to plot
on-line and save data for post-run plotting. The significance of these
statements being in the Step sub-region is that they are executed at every
integration step. If they had appeared in the Communication sub-region, output
would be generated at regular time intervals as defined by the reserved
variable Cint.

The Experiment (which comprises all statements following the program module
definitions) includes some local declarations (lines 44 and 45); statements to
set the system parameters A and B (lines 47 and 48) and statements to set the
simulation parameters Tfin, Cint and Nstep (lines 50 to 52). Tfin is the final
time at which the simulation run will terminate. Time will run from Tstart
(default value 0.0) to Tfin. Cint specifies that the Model and Submodel
Communication sub-regions are executed at regular time intervals of 0.5s and
Nstep specifies that there will be a minimum of 5 integration steps in each
communication interval. (There may be more steps if an adaptive integration
algorithm is used where the step length may be reduced to satisfy the error
criteria, or discontinuities occur). The main part of the experiment is a loop
in which values are read for the variables Gain and Ti (the controller
parameters) and the model is invoked. When the program experiment is run, the
user is prompted to enter values for Gain & Ti from the command prompt
(terminal) window or from a special input window (depending on how the model is
invoked – from the command line or via ESL-Studio/ESL-SEC). Note that the
Terminate statement stops the loop if a Gain of zero is entered. The
Clear_screen statement closes the run-time plot.

### Running the Program

There are three ways to run an ESL program: from a command prompt (terminal);
from the ESL-SEC (Simulation Execution Control) program or from ESL-Studio.
First of all, type in or copy the code for the example program into a text file
named *example.esl* (if you copy the code you need to delete the line numbers).

#### Running from a command prompt (terminal)

Open a command prompt (terminal) in the directory where you have saved
*example.esl*.

The simplest way to run the program, using the interpreter option, is to type
the command:

	esl example

This will invoke the ESL compiler and, if there are no compilation errors, it
will then invoke the ESL interpreter. You should get a response similar to that
below:

	C:\Temp\ESL examples>esl example

	C:\Temp\ESL examples>esl example
	**** E S L Compiler v8.3.1.6
	**** Copyright (c) J G Pearce. 2025
	< INTEG 0 WARNINGS 0 ERRORS >
	< SYSTEMPARAMETERS 0 WARNINGS 0 ERRORS >
	< ERRORSQUARED 0 WARNINGS 0 ERRORS >
	< PICONTROLLER 0 WARNINGS 0 ERRORS >
	< SYSTEM 0 WARNINGS 0 ERRORS >
	< CONTROLSYSTEM 0 WARNINGS 0 ERRORS >
	< EXP$MN 0 WARNINGS 0 ERRORS >
	**** E S L Interpreter Run-time v8.3.1.6
	**** Copyright (c) J G Pearce. 2025
	Gain, Ti:

Enter values for the gain (Gain) and the integral control parameter (Ti), say
1.0 and 1.0. A run of the model will take place, a value should be printed for
the cost function and an ESL plot generated (note the Plot is generated from
*Plot* statement – line 40):

	Gain, Ti: 1.0 1.0
	Cost = 0.26006
	Gain, Ti:

The ESL plot you should see is shown in [Figure 35](#figure_35):

<span id="figure_35"></span>Figure 35 - ESL Plot from example.esl

![](images/figure_35.png)

Further values may now be entered for Gain and Ti giving corresponding cost
function values and additional graphs on the same ESL Plot. Entering a value of
zero for Gain (and any value for Ti) will terminate the experiment loop and the
program.

You will find the full range of esl command line options in the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf).

#### Running from ESL-SEC or from ESL-Studio

Sections [A Simple Example](tutorial-02.md) and
[Extending the Example - Graphical Submodels](tutorial-03.md) showed you how to
run a *graphically* defined simulation from the ESL-SEC Simulation Execution
Control window (this was the window that opened when you issued a Run command
from ESL-Studio). From ESL-SEC you not only had control over the running of
your simulation, you also had access to *Simulation Parameters* and all
*Variables* and *Parameters* defined in your model. You were also able to
specify *Runtime Displays* and were able to access other *Advanced Simulation
Options*. ESL-SEC can be invoked from ESL-Studio or started from a command
prompt (terminal) to interactively run any *textually* defined ESL program,
giving you all the interactive features available for graphical models. For
further information on using ESL-SEC, refer to the ESL-Studio Help Pages.

In the first instance we will simply run the ESL program *example* as it
stands.

Either start ESL-SEC from a command prompt (terminal):

	C:\Temp\ESL examples>esl_sec

or from the ESL_Studio Simulate&gt;Simulation Execution… menu selection. Click
*Setup* and navigate to example.esl in the *Simulation* text box (the function
of the *Specification file* text box is explained later). The dialog should
appear as in [Figure 36](#figure_36).

<span id="figure_36"></span>Figure 36 - Simulation Setup dialog

![](images/figure_36.png)

*Execution Command* allows you to select from several command line options. If
you select *Compile, Translate, Link and Execute*, you can select C++ or
FORTRAN language options and specify additional link objects (external
libraries etc). You will need to have ESL-Pro and the appropriate compilers
installed to use these options. Advanced users can also select *Custom Run
Command* and set their own Run command. In our case, leave the default
Execution Command (Compile and Interpret (.esl)) and simply click the *Load*
button. This will return to ESL-SEC with the simulation ready to start.
Clicking the *Start* button will open a User Input dialog corresponding to the
*Read* statement in line 55 of the program ([Figure 37](#figure_37)).

<span id="figure_37"></span>Figure 37 - User Input dialog for example.esl

![](images/figure_37.png)

Enter values for Gain and Ti as before and click OK. This will produce the same
ESL Plot you obtained when running the program from a command line. The value
of *Cost* (Print statement in line 58) will appear in the message panel of
ESL-SEC when you click the Continue button and OK the warning that “Continue
may end the simulation” and you will get back to the User Input dialog and be
able to enter further values for Gain and Ti (as before, entering a Gain of
zero will terminate the program).

!!!note
	The option to translate and run an ESL program in FORTRAN or C++ requires
	the appropriate compiler to be installed on your computer. See the
	[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf)
	for details.

Although the exercise described above demonstrated that any ESL program that
can be run from a command prompt (terminal) can also be run from ESL-SEC (from
a command prompt (terminal) or from ESL-Studio), it does not make full use of
the interaction offered by ESL-SEC. If you were intending to run your ESL
program under ESL-SEC, you would not normally hard-code user input, output and
plotting requirements in the program – these can all be specified interactively
when running the program. This gives greater flexibility; for example you can
easily change the graph plotting specification between runs, and change the
values of *any* parameters from ESL-SEC.

To illustrate this, edit the model and experiment of your program example.esl,
as shown below, and save as example1.esl. Note that the model argument list has
been removed; Gain, Ti and Cost have been re-declared as local parameters and a
variable; the Plot and Prepare statements have been commented out; the Gain, Ti
and Cost declaration in the experiment has been commented out; the loop has
been replaced with a simple model call; and the Clear_Screen statement has been
commented out.

<pre markdown="1">
<code>  ...................
  ...................
  <span class="darker">Model ControlSystem;</span>
 -- Top-level model
    Real:Demand, Response, Error, ActuationSignal, FeedbackSignal;
    <span class="darker">Parameter Real: Gain/1.0/, Ti/1.0/;</span>
    <span class="darker">Real: Cost;</span>
  Initial
    Demand := 1.0;
  Dynamic
    Error := Demand - FeedbackSignal;
    ActuationSignal := PIController(Gain, Ti, Error);
    Response := System(ActuationSignal);
    FeedbackSignal := Transfer(1/(0.1*s + 1))*Response;
    Cost := Integ(0.0, ErrorSquared(Response, Demand));
--    Step
<span class="darker">--    Plot "Control System", t, Demand, [Response], 0,Tfin,0,2;
--    Prepare " ",t,Demand,Response,ActuationSignal,FeedbackSignal;</span>
    End ControlSystem;

 -- Experiment
    Use SystemParameters;
<span class="darker"> -- Real: Gain, Ti, Cost;</span>
 -- Set system parameters
    A := 100.0;
    B := 10.0;
 -- Set simulation parameters
    Tfin := 5.0;
    Cint := 0.5;
    Nstep := 5;
    <span class="darker">ControlSystem;
-- Clear_Screen;</span>
End_Study</code>
</pre>

Re-enter the Setup dialog and load example1.esl. Click *Runtime Displays*
([Figure 38](#figure_38)) to specify Plots, Tables and Prepare output.

<span id="figure_38"></span>Figure 38 – Runtime Displays dialog

![](images/figure_38.png)

For example, to define a new plot, select the *Plot tab*. The default name for
the first plot is *Plot 1*, which you can change if preferred from the *Rename*
button. Select the model (CONTROLSYSTEM) from the Modules panel and select the
variables to be plotted from the Variables panel (either double click a
variable or click the variable followed by the Add button) – *DEMAND and
RESPONSE* in this case. The Remove, Move Up and Move Down buttons can be used
to rearrange the list of plot variables. The Properties button allows you to
refine the appearance of the plot, for example – specify a title and display
grid. Finally click *Show Display* to open a plot window. Prepares can be
specified in a similar manner from the Prepare tab.

You can set up a table, (from the Table tab) to show the value of the cost
function, *Cost*. Under the table Properties, select Monitor from the Style
options. This will display just the current value of *T* and *Cost* (rather
than a full tabulated list) and will therefore show the final value at the end
of each run (as was the case when running from a command line). Do not forget
to click *Show Display* to open the table.

If you now click Start on Simulation Execution Control window, you should get
one run of the model using the default values of Gain and Ti of 1.0 and 1.0
(specified in their declaration statement). The values of Gain and Ti can now
be changed from the Variables dialog (click *Variable* on the Simulation
Execution Control window) and further runs made as described under 
**[Varying Parameter Values](tutorial-02.md#varying-parameter-values)**. Don’t
forget to click Rerun and Continue to obtain each new run.

[Figure 39](#figure_39) shows a typical appearance after three runs of the
program initiated from Simulation Execution in ESL-Studio.

<span id="figure_39"></span>Figure 39 - Running example1.esl from ESL-Studio

![](images/figure_39.png)

Finally click *Exit* on the Simulation Execution Control window to terminate
the simulation. You will get a warning – “This will terminate the simulation.
Do you wish to continue?” – click *Yes*. This will open a final window -
*Specification Changed* ([Figure 40](#figure_40)).

<span id="figure_40"></span>Figure 40 - Specification Changed Dialog

![](images/figure_40.png)

This gives you the option to save a specification file (.sec) which records all
the interactive changes made to the program in the current session (Simulation
Parameters, Runtime Displays etc). You can view the changes and decide which,
if any, to save. You could use the same filename as the ESL program, *example1*
and this will create a specification file – *example1.sec*.

For subsequent runs of the simulation, the specification file may be entered in
the Simulation Execution Control, via the File&gt;Setup Simulation menu, in the
Setup Simulation dialog *Specification File* box. ([Figure 41](#figure_41)).
This will cause the ESL simulation and all parameter and display specifications
that were saved to be loaded.

<span id="figure_41"></span>Figure 41 - Specification file in Setup

![](images/figure_41.png)
</section>
