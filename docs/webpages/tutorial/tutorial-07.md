<section id="tutorial-07" class="tutorial" markdown="1">
# Advanced Features

In this section we introduce some of the more advanced features of ESL. As with
the previous material in this User Guide, the aim is to give a broad overview
of the topics. A more in-depth treatment will be found in the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf).

## Discontinuities

### What are Discontinuities?

A discontinuity is an event which causes the algebraic or differential
equations representing the system to suffer a *jump* or *step* change in one or
more modelling variables. Such events are very common in real systems, for
example limits, dead-space, hysteresis etc. Integration algorithms cannot
integrate satisfactorily in the presence of discontinuities. In mathematical
terms the function is *piece-wise continuous* with a discontinuity representing
an abrupt change in a state variable, or its first or higher derivative. A
discontinuity within an integration-step invalidates the Taylor series
representation of the step, and consequently any of the integration algorithms
used.

Although ESL protects integration from discontinuities, it is helpful to
understand the consequences of an *unprotected* discontinuity on the
integration process:

- *Fixed-step explicit* - causes erroneous results as the method is attempting
  to match Taylor series which is invalidated by the discontinuity. Small
  steps, giving longer execution times minimises this effect.
- *Variable-step explicit* - the method gives inaccurate results which are
  reflected in the error estimate. This causes the step mechanism to reduce the
  step which spans the discontinuity to a very small value at which the effect
  of the discontinuity is minimal. The final result usually has good accuracy
  but at the expense of excessive computation time.
- *Implicit methods* – are even more sensitive to discontinuities. The result
  is possibly an abortion, very slow execution and/or erroneous results.

### Handling Discontinuities in ESL

ESL incorporates an integration-discontinuity control mechanism which
accurately and efficiently detects and locates discontinuities. ESL does not
allow a discontinuity to occur within an integration-step. It arranges for it
to occur after the end of one step and before the beginning of the next, that
is between steps. This would normally lead to a gross time error, however at
the end of each step a check is made to see if a discontinuity has occurred
during the step. If this was the case, the step is repeated with a shorter
step-length based on an interpolation of the discontinuity function (the
relational expression describing the discontinuity). The interpolation process
is repeated until the end of step occurs just after the point of discontinuity,
but within a specified error bound. The change to a modelling parameter may
then be made between steps, before proceeding with the simulation of the new
state of the system. As the control mechanism does not allow any change to take
effect during an integration-step, the integration routines are protected from
the effects of a discontinuity occurring in mid-step.

The method is illustrated in [Figure 43](#figure_43). Here a discontinuity
occurs when the variable *A* becomes greater than or equal to the variable *B*.
A discontinuity function is defined as *θ*=*A* − *B* .

<span id="figure_43"></span>Figure 43 - Discontinuity detection

![](images/figure_43.png)

The sequence is:

- Step (1) has been computed by the integration algorithm, integration accuracy
  criteria have been satisfied.
- The discontinuity detection control, however, detects a discontinuity as *θ*
  has changed sign. It uses linear interpolation to suggest a step-length, step
  (2) that will be close to the point of discontinuity. Note that the linear
  interpolation *aims* for the centre of the error band.
- Step (2) is undertaken, but again it *overshoots* the discontinuity, and a
  further interpolation is used to refine the step-length, that is step (3).
  This and any subsequent interpolation use quadratic, rather than linear,
  interpolation based on three values of *θ* which span the discontinuity.
- The result of step (3) is that *θ* now lies within the error-bound, and the
  discontinuity is regarded as being accurately detected.
- The result of the relational operation, A &gt;= B, is now set to be true;
  during previous steps 1, 2 and 3, it had been maintained false.
- The recovery step, step (4), is computed using the new result of the
  relational operation. This step *aims* for the same point in time as the
  original step, step (1), in which the discontinuity was first encountered.
- Step (5) is a normal step following the discontinuity process.

### Representation of Discontinuities in ESL

The ESL library contains submodels for dealing with commonly occurring
discontinuities such as limiters, dead-space and hysteresis. However, two
language constructs are available for modelling any non-standard discontinuous
functions. These are the *If clause* and the *When statement*.

#### If clause 

The If-clause is part of a modelling code assignment statement, and it may only
appear in the dynamic region of a model or submodel. It acts as a two-way, or
multiple-way, switch which assigns a single value to a variable, for example:

	y:= If a > b Then x1 Else x2;

	y:= If a > b Then x1 Else_If x< 0.0 Then x2 Else x3;

	y:= If a > b and c >= (2*threshold) Then x1 Else x2;

	y:= If a > b or c > b Then x1 Else x2;

The final *Else* is mandatory because an assignment must always be made to the
variable. Additional *Else_If* clauses introduce further branches, or choices.

The value given to the variable *y* corresponds to the first logical expression
which is true.

!!!note
	It is the logical expressions in the above examples that generate the
	discontinuity functions, that is expressions involving logical comparisons
	like &gt; &lt; &gt;= etc..

The following code shows the implementation of a limiter submodel using the
If-clause:

	SUBMODEL LIMIT(REAL:y := CONSTANT REAL:LL,UL; REAL:x);
	-----------------------------------------------------------------
	-- A limiter sets lower and upper limits on the amplitude
	-- of an input variable. The calling sequence is:
	--
	--    y:= LIMIT(LL,UL,x)
	--
	-- where:
	--    LL is the lower limit;
	--    UL is the upper limit;
	--    x is the input variable.
	--    y is given a value such that:
	--          y = x, if LL < x < UL,
	--          y = UL, if x >= UL,
	--          y = LL, if x <= LL.
	--
	-- Note the inputs LL, UL must be UL > LL, and are assumed
	-- constant throughout a run. The output is an algebraic
	-- variable.
	-----------------------------------------------------------------
	  REAL: range,xnorm;
	INITIAL
	  if LL >= UL then
	    print "**** Error in LIMIT: Limits not consistent";
	    STOP;
	  end_if;
	  range:= UL-LL;
	DYNAMIC
	  xnorm:= (x-LL)/range;
	--
	  y:= if xnorm > 1.0 then UL
	      else_if xnorm < 0.0 then LL
	           else x;
	--
	END LIMIT;

#### When statement 

The *When* statement is a modelling code statement which may only appear in the
dynamic region of a model or submodel. Its operation is fundamentally different
from the If-clause. The If-clause is active on each execution of the dynamic
region and causes an assignment to be made. The *When* body, however, is *only*
executed at the instant when its logical expression become true. Consider:

	When x >= ul Then
	  Print "x >= ul has changed from FALSE to TRUE at time= ", T;
	  trigger:= true;
	End_When;

The body of the *When* statement is procedural, non-modelling code, which is
only executed at the instant when the logical expression, *x &gt;= ul*, changes
from false to true. The *Print* statement accurately reflects the situation.
Note in this example that if *trigger* is used elsewhere in the dynamic region,
then it must have been initialised in the Initial region, or in its
declaration. The above, however, will only set *trigger* when *x* becomes
greater than or equal to *ul*, and *trigger* is never reset. The following
addresses this situation:

	When x >= ul Then
	  trigger:= true;
	When x < ul Then
	  trigger:= false;
	End_When;

!!!note
	Multiple When statements can be concatenated together with a single End_When.

The following code shows the implementation of a sample and hold submodel using
the When statement:

	SUBMODEL SAMHLD(REAL:y := CONSTANT REAL:per; REAL:x);
	-----------------------------------------------------------------
	-- Samples and holds the value of an input variable.
	-- Samples are taken periodically and the output is the
	-- value of the last sample taken. The calling sequence is:
	--
	--    y:= SAMHLD(per,x)
	--
	-- where:
	--    per is the sampling period;
	--    x is the input variable;
	--    y is given a value such that:
	--          y = x, initially,
	--          y = x, at the last sampling period.
	--
	-- Note per is assumed constant throughout a simulation run.
	-- The output is a memory variable.
	-----------------------------------------------------------------
	  REAL: start;
	INITIAL
	  y:= x;
	  start:= T;
	DYNAMIC
	  when T - start >= per then
	    start:= start+per;
	    y:= x;
	  end_when;
	--
	END SAMHLD;

## Segments

An important feature of ESL is its *segment* structures. Segments were
originally included in ESL as a means of providing a parallel processing
capability to improve execution times. The idea is that a large simulation can
be broken down into self-contained segments that can be executed in parallel on
different processors or networked computers. Communication takes place between
segments at pre-determined communication points through a TCP IP protocol. We
shall see that segments are useful even when they are not executed in a truly
parallel manner in supporting multi-rate simulations and also that segments
provide the means of embedding ESL simulations in other programs.

There are three types of segment in ESL:

- *Emulated segments* – these allow parallel operation to be emulated on a
  single computer – useful for implementing multi-rate simulations and for
  testing parallel segments before assignment to separate processors.
- *Remote segments* – these can be assigned to different processors for truly
  parallel operation.
- *Embedded segments* – used where an ESL model is to be integrated with
  another application.

### Emulated Segments

A large simulation will typically include some parts which have fast dynamics
(or small time constants) while other parts will have much slower dynamics (or
long time constants). Consider, for example, an all-electric ship. The
inverters and motor control circuitry will have very small time constants,
perhaps sub-microsecond; the propulsion motors will have longer time constants,
maybe of the order of milliseconds; while the dynamics of the ship itself would
be characterised by time constants of seconds or larger. If the whole
simulation is written as a single model-submodel structure, the integration
step-length (and hence the time taken for the simulation to run) will be
determined by the parts that have the fastest dynamics. Emulated segments allow
different parts of the simulation to use the most appropriate step-length and
integration algorithm, while still running the simulation on a single computer,
and so achieving much shorter simulation times.

Emulated segments are defined within an ESL Study and called from the
communication region of the model. The model may include some part of the
simulation or may simply be the means of linking the individual segments. The
general structure is shown below:

	Study
	  <packages, procedures and submodels>
	  .........
	  Segment Seg1(Real:out := Real:in);
	  .........
	  Initial
	    CINT := ...;
	    NSTEP := ...;
	    ALGO := ...;
	  .........
	  Dynamic
	  .........
	  End seg1;
	  <further segments>
	  Model Mod1;
	  .........
	    Dynamic
	    .........
	      Communication
	        Seg1(y := x);
	        .........
	  End Mod1;
	  .........
	  Mod1;
	End_study

The structure of a segment is identical to that of a model. The simulation
parameters to be used by the segment (CINT, NSTEP, ALGO) must be set in the
segment initial region. CINT will normally be the same as that used by the
model, but different values of NSTEP and ALGO may be set allowing a different
integration step-length and/or integration algorithm to be used by the segment.
An ESL Study may contain multiple segments – all called from the model
communication region. The segment in the example has only one input and one
output – in general a segment may have multiple inputs and outputs.

An example of a program which uses an emulated segment *seg1.esl* will be found
in the ESL installation*…esl\examples* directory and is described in some
detail in the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf).
It is suggested that as an introduction to ESL segments, you examine and run
this example.

### Remote Segments

Remote segments provide true parallel or distributed simulation over a network
of computers using a client/server arrangement – the main simulation (model and
experiment) being the client and the segments the servers.

The main difference between remote segments and emulated segments is that the
remote segments are typically converted into executable code (via the FORTRAN
or C++ translation route with ESL-Pro) and copied to the computers on which
they are to run. The general syntax for a remote segment is:

	Remote
	  <packages, procedures and submodels>
	  .........
	  Segment Seg1(Real:out := Real:in);
	  .........
	  Initial
	    CINT := ...;
	    NSTEP := ...;
	    ALGO := ...;
	  .........
	  Dynamic
	    .........
	  End seg1;

Note that the code begins with the keyword *Remote* and contains one and only
one segment plus associated packages, procedures and submodels. There is no
model, experiment and no final *End_study* statement. The program structure has
to be: ESL compiled; translated into FORTRAN or C++; compiled and linked to
create an executable. The executable must then copied to the remote computer on
which the segment is to be executed.

!!!note
	Different instances of the same segment may be run on different computers.

The main simulation (the client), containing the model, must include external
segment declaration statements (just the segment declaration statements from
the remote structures followed by the keyword *External*), for example:

	Study
	  <packages, procedures and submodels>
	  .........
	  Segment Seg1(Real:out := Real:in)External;
	  .........
	  <further external segment declarations>
	  Model Mod1;
	  .........
	    Dynamic
	    .........
	      Communication
	         Seg1(y := x);
	         .........
	  End Mod1;
	  .........
	  Mod1;
	End_study

Before the distributed simulation can be run, a *segment location file* must be
created on the local computer (where the main simulation is located). This file
must have the same name as the main simulation program but with extension
“.rem” and is used to associate a segment name with a host and executable file.
The segment location file has the general form:

	segment_name<Spaces>remote_host_reference<Spaces>remote_simulation_command

where *segment_name* is the name as given in the main ESL model:

*remote_host_reference* has the form:

	[ protocol ':' ] [ remote_user '@' ] remote_host_name

The *protocol* may be one of:

- `rsh` - the remote simulation will be launched via the *rsh* protocol.
  Note
  that this is the default protocol and may be omitted.
- `ssh` - the remote simulation will be launched via the *ssh* protocol.
- `esl` - the remote simulation will be launched via the custom ESL
  protocol. This requires the ESL Launcher and is the recommended option (see
  below).

*remote_user* is for the *rsh* & *ssh* protocols (if required). This will
default to the same name as the user on the local host so is generally not
required.

*remote_host_name* may also be an IPv4 address. Also a dash "-" may be used to
indicate the localhost. In that case, or if *remote_host_name* is for the
current (local) computer, ESL does not use the protocol (if specified) to
launch the remote segment as it can launch it locally in another process.

The ESL Launcher is started on the remote computer using:

	esl_launcher

!!!note
	ESL-Pro must be installed and explicitly authorised on the remote computer
	to use the esl protocol.

As an example, consider *seg1m.esl *and* seg1r.esl* from the …*esl\examples*
directory.

*seg1m.esl* is the main simulation (the client):

	-- File seg1m.esl - basic segment example, specifies model
	-- with segment defined as external or remote segment
	-- (see file seg1r.esl).
	--
	STUDY
	INCLUDE "realpl";
	INCLUDE "integ";
	INCLUDE "stepp";
	--
	SEGMENT SEG(REAL: segout:= REAL: segin,Taus) EXTERNAL;
	END SEG;
	--
	MODEL MODSEG(REAL: y:= REAL: Tau);
	  REAL: x,xf,in;
	  REAL: Tauf/0.6/;
	  LOGICAL: log;
	INITIAL
	  x:= 0.0;
	DYNAMIC
	  log:= STEPP(6.0);
	  in:= if log then 0.0 else 1.0;
	  y:= INTEG(0.0,(in-y)/Tau);
	  xf:= REALPL(0.0,Tauf,x);
	STEP
	  PLOT T,y,0,TFIN,0,1;
	  PREPARE "seg1m",T,y,x,xf;
	COMMUNICATION
	-- Segment invocation
	  SEG(x:= y,Tauf);
	--
	END MODSEG;
	-- EXPERIMENT
	  REAL: y,Tau/2.0/;
	  CINT:= 0.5; NSTEP:= 10; TFIN:= 16.0; ALGO:= RK5;
	-- Model invocation
	  MODSEG(y:= Tau);
	--
	END_STUDY

Notice the *EXTERNAL* statement in the segment declaration and the segment
invocation in the *COMMUNICATION* region.

*seg1r.esl* is the remote segment (the server):

	-- seg1r.esl - remote Segment to be used in connection with
	-- model defined in file seg1m.esl.
	--
	REMOTE
	INCLUDE "realpl";
	--
	SEGMENT SEG(REAL: segout:= REAL: segin,Taus);
	INITIAL
	  CINT:= 0.5; NSTEP:= 10; TFIN:= 16.0; ALGO:= RK4;
	DYNAMIC
	  segout:= REALPL(0.0,Taus,segin);
	STEP
	  PREPARE "seg1r",T,segout,segin;
	--   PLOT T,segin [segout],0,tfin,0,1;
	COMMUNICATION
	  tabulate t,segin,segout;
	--
	END SEG;

Notice the *REMOTE* statement at the start of the code and the simulation
parameter specifications in the *INITIAL* region – these will be used for the
segment.

Both programs can be compiled, translated to C++ (say) and linked to generate
executables on the local computer using:

	esl -cccl seg1m

	esl -cccl seg1r

copy *seg1r.exe* to the remote computer (say *PC001*).

If you are going to use the esl protocol (recommended), create a segment
location file *seg1m.rem* on the local computer containing:

	SEG esl:PC001 seg1r

Start a command prompt (terminal) on the remote computer in the directory
containing *seg1r.exe* and run the ESL Launcher:

	esl_launcher

and start the main simulation on the local computer:

	seg1m

This should generate some tabulated output and the graph shown in
[Figure 44](#figure_44) on the local computer. These results should be
identical to those generated by the *seg1.esl* emulated segment example
referred to in the previous section.

See the 
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf)
for further details of how to develop and run remote segments.

<span id="figure_44"></span>Figure 44 - output from remote segment example seg1m/seg1r

![](images/figure_44.png)

### Embedded Segments

The embedded segment provides a means of generating code that can be called
from another non-ESL program – thus enabling the segment to be *embedded* in
another program.

In an ESL embedded segment, all interface variables appear in ESL *Packages*.
The code below is an example of an embedded segment for a simple linear model
of a dc motor. Inputs to the model appear in the package Esl_inp; State outputs
appear in the package Esl_state and algebraic outputs in package Esl_out. The
package Esl_par contains parameters which should be accessible to the user and
Esl_view contains viewables, that is any variables that may be plotted or are
used to drive visualizations. The dynamic model itself is defined in the
*Segment* structure. The choice of package name is entirely up to you, however
package name beginning ESL\_ are automatically exposed by the ‘eslgen’ command
(see *options* below). You could declare all the interface variables in a
single package – multiple packages have been used here to help distinguish the
use of the variables.

	EMBEDDED
	Package Esl_inp;
	  Real: va, tl;
	End Esl_inp;
	--
	Package Esl_state;
	  Real: ia, Wa;
	End Esl_state;
	--
	Package Esl_out;
	  Real: v_error;
	End Esl_out;
	--
	Package Esl_par;
	  Parameter Real:Kt/0.0275/, Kb/0.04/, Ra/9.0/,
	    La/4.065e-03/, Ja/1.71e-06/, Ba/1.5e-04/;
	End Esl_par;
	--
	Package Esl_view;
	  Real: v_back, t_motor, t_avail;
	End Esl_view;
	--

	Segment dc_motor;
	  Use Esl_inp; Use Esl_state;
	  Use Esl_out; Use Esl_par;
	  Use Esl_view;
	  Real: i, w, ve, vb, tm, ta;
	  Dynamic
	    ve:= va-vb;
	    i:=Transfer(1/(La*s + Ra))*ve;
	    tm:= Kt*i; ta:= tm-tl;
	    w:= Transfer(1/(Ja*s+Ba))*ta;
	    vb:= Kb*w;
	  Communication
	    ia := i; wa := w;
	    v_back := vb; v_error := ve;
	    t_motor := tm; t_avail := ta;
	End dc_motor;

Using an ESL-Pro utility, *eslgen*, on Windows an embedded segment may be
compiled into:

- a dynamic link library (DLL) providing a function interface which can be used
  in Microsoft Visual Basic or Visual C++ projects; a COM object, which can be
- used in Visual C++ projects (in an object oriented manner) and also other
  control/ActiveX hosts (such as Web Browsers);
- or a .NET Framework assembly, which can be used in any .NET Framework project
  such as C#.

The *eslgen* command has the following form:

	eslgen -dll|-com|-comnr|-clr filename {io_packages}

The options are:

	 -dll   - create a DLL from an ESL embedded segment
	        eslgen -dll file_no_ext {io_packages}
	 -com   - create a COM object from an ESL embedded segment and register it
	        eslgen -com file_no_ext {io_packages}
	 -comnr - create a COM object from an ESL embedded segment
	          (but do not register it)
	        eslgen -comnr file_no_ext {io_packages}
	 -clr   - create a .NET (2+) assembly from an ESL embedded segment
	        eslgen -clr file_no_ext {io_packages}
	The {io_packages} are the names of ESL packages that are to be
	exposed. If none are specified, any beginning "Esl_" will be exposed.

The generated embedded segment code (whether it be DLL, COM or .NET) provides a
set of functions or methods for running the code. These are listed in 
[Table 1](#table_1), below. In addition to these functions, mechanisms are
provided for accessing the interface variables (as declared in ESL packages).
The detail of how to call the functions and access the variables depends on
which type of code has been generated (DLL, COM or .NET) and is described in
detail in the
[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf).

The idea is that, after calling ExStrt to initialise the code, any parameters
(including simulation parameters) may be set or changed. ExInit is then called
to initialise the segment (the Initial region is executed). ExSim is then
called repeatedly in a loop to keep advancing the segment by the communication
interval, CINT, on each call. Inputs are passed to the segment before each call
of ExSim, and outputs retrieved after each call. For CLR operation, a special
function, ExPrestep is provided to update segment outputs that depend directly
on the inputs without advancing time. At any time the segment can be
re-initialised by calling ExInit. When the simulation is complete the function
ExFin is called to properly terminate the code.

<span id="table_1"></span>Table 1 - Embedded segment functions

|  |  |
|----|----|
| ***Name*** | ***Meaning*** |
| ExStrt | Prepare embedded code for use - must only be used once at program start. |
| ExInit | Initialise embedded segment for a single simulation run. |
| ExSim | Advance Simulation by one time-frame (specified by the simulation parameter CINT). |
| ExPrestep | Evaluate algebraic outputs without advancing the simulation (CLR only). |
| ExFin | Close down simulation - must only be used once at program termination. |

!!!note
	Please refer to the on-line
	[*documents*](https://www.isimsimulation.com/documents/)* *or contact
	ESL Software for further details on the use of embedded segments
	including directly producing FORTRAN or C++ code that may be used to
	invoke the simulation in an application.

Embedded segments are a powerful feature of ESL allowing simulations to be
easily incorporated various applications. Examples of the use of embedded
segments include training simulators where, the graphical user interface has
been provided by other software, a C++ program say, which calls upon an
embedded ESL program to provide the underlying dynamic simulation.
</section>
