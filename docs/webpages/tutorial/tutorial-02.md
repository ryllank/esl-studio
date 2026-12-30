<section id="tutorial-02" class="tutorial" markdown="1">
# A Simple Example

You will create a simple single-input, single-output feedback control system
application. This will introduce the following features:

- layout of the ESL-Studio Integrated Development Environment (IDE)
- simulation elements
- use of the graphical editor to create a top-level block diagram
- setting simulation element properties
- use of the display elements
- running and interacting with the simulation
- post-run plotting

The example to be considered is the feedback control system shown in block
diagram form in [Figure 1](#figure_01):

<span id="figure_01"></span>Figure 1 - Feedback Control System

![](images/figure_01.png)

We are interested in the response of the system for different types of input
(step, sinusoidal, etc) while varying the values of the gain (*K*) and feedback
time constant (*T*<sub>*c*</sub>). 
Initially, *K* = 2.0 and *T*<sub>*c*</sub> = 0.1 seconds.

## Creating the Block Diagram

Start ESL-Studio - usually from the Start Menu. The appearance of the
ESL-Studio IDE will be similar to [Figure 2](#figure_02).

<span id="figure_02"></span>Figure 2 – ESL-Studio Main Window

![](images/figure_02.png)

The central main view area can contain different views. They can be selected
with tabs at the top of the main view area. These views are primarily used to
represent or model the simulation, for example as block diagrams. By default,
ESL-Studio creates a diagram view in the main view area to allow you to create
a block diagram for your simulation model.

There are also secondary views or "panes" primarily used for information or
editing. They may be docked in various locations round the main view area or
floated free (as secondary windows). The main panes are:

- Toolbar – provides short cuts to most common menu selections.
- Application – displays the structure of the current application.
- Elements – lists the available simulation elements in a tree structure.
- Properties – displays the properties of a selected simulation element.
  If no element is selected, the top-level properties of the module are
  displayed. If the Help box is checked, the bottom section of the properties
  pane displays explanations and help for selected properties.
- Messages – where build information and error diagnostics are displayed.

Visibility of the above panes may be changed from the View menu.

ESL-Studio runs in one of two modes: Edit mode and Browsing mode. On start-up
it is in Edit mode in which you create simulation models. When you run your
simulation it is in Browsing mode in which you may inspect your simulation
model but not edit it.

By expanding Input/Output (and below) in the Elements pane, find and select a
Step Input and drag it on to the diagram in the main view area. Similarly,
under Common Elements, select Summer, Constant Multiplier and two Transfer
Function elements and drag them to the diagram in the arrangement shown in
[Figure 3](#figure_03). (Alternatively, double clicking an element will place
it at the centre of the main view area, from which it can be moved to the
required position.)

<span id="figure_03"></span>Figure 3 - Positioning Simulation Elements

![](images/figure_03.png)

Note that the orientation of the lower Transfer Function has been reversed by
selecting a Left/Right flip from its context menu, which is displayed when you
do a right mouse click on the element.

!!!tip
	To see more detail on any of these screenshots you may open the image in a
	new tab in your browser.

The simulation elements can now be interconnected as shown in 
[Figure 4](#figure_04). To do this, select a simulation element connection port
(at the end of its stem), with a left mouse click, extend the signal line to
the next port, and complete the connection with a further left mouse click. You
will see a slight flash of the connection port when the signal line is properly
connected to it, and the line will stay with the simulation element if you move
it. In general, changes in direction of the signal lines are introduced
automatically. However, intervening nodes may be created by additional left
mouse clicks.

<span id="figure_04"></span>Figure 4 - Interconnecting Simulation
Elements

![](images/figure_04.png)

Signal lines started in error can be abandoned by a right mouse click. Existing
signal lines and nodes can be removed through their appropriate context menu
option.

!!!tip
	In general, if you make any mistakes editing in ESL-Studio, the most
	straightforward way to get back is to *Undo* those changes in the undo/redo
	stack. This can be done via the Edit&gt;Undo menu, or by clicking the
	equivalent toolbar icon, or, in a diagram, the key combination Ctrl-Z.

## Setting Properties

First, set a couple of global properties of the module. Click on a blank area
of the diagram and examine the Properties pane (on the right-hand side of the
screen in [Figure 2](#figure_02)). We can set the *ESL Name* and a 
*Description*, for example: *tutorial1* and *Feedback Control System*.

When a property is selected, a brief explanation of its function and use
appears in the bottom section of the Properties pane, if the Help box is
checked.

*ESL Name* will be used for the generated ESL code and *Description* is just
that. Both these properties may be annotated by expanding *Annotation* and
checking *ESL Name* and *Description*. This information will now appear in the
top left of the diagram. Both pieces of text can be moved together by selecting
and dragging (with the left mouse button down), or individually by double
clicking one and dragging. Also, a double-clicked piece of text can have its
size and colour changed from the Properties pane.

Other properties displayed for the module are *Model Type*, which is initially
set as *model*, *Use Packages* and *Experiment*. There will be more about these
properties later.

We are also going to declare two Model Parameters for the gain (K) and
time-constant Tc. Model Parameters are variables whose values can be
interactively changed while the simulation is running. To create a new
parameter, click the plus sign next to *Parameter* at the top of the Properties
pane. Expand the parameter *Par*, change its *ESL Name* to *Gain* and its
*Value* to *2*. In a similar manner, create a second Parameter, *Tc* with a
value of *0.1*. The Properties pane should now look like [Figure 5](#figure_05)
(with items expanded, you may need to scroll in the pane to see all of it).

<span id="figure_05"></span>Figure 5 - Model Properties

![](images/figure_05.png)

!!!note
	At this point, it is a good idea to save the application through the
	File&gt;Save menu. Navigate to a suitable working directory and give the
	application a suitable name, for example: tutorial1 (here, we use the same
	name as given to the model's ESL Name) then it will be saved as
	tutorial1.eslstudio. You can save the application from time to time during
	its development and, anyway, will be prompted to save it if changes have
	been made when you exit ESL-Studio.

The next stage is to set the simulation element properties. You can select any
of the simulation elements in the diagram by a left click. Its properties
(which generally include settable attributes) are displayed in the Properties
pane.

### Step Input Properties

The Step Input Properties are shown in [Figure 6](#figure_06). 

<span id="figure_06"></span>Figure 6 - Step Input Properties (initial)

![](images/figure_06.png)

Note that some properties are fixed – for information only and some can be set
or changed.

In this case the top-level properties are:

- Type – the type of simulation element
- Summary – a summary of the functionality of the element
- Help – a link to ESL-Studio Help Pages for the element - double click in the
  row to open the link in your browser
- View – where applicable double click in the row to see the underlying
  ESL submodel code in an ESL view in the main view area
- Description – allows a description of the *particular* element to be added
- Annotations – annotation text(s) to be added to the element on the diagram
- Attributes – attributes specific to the particular type of simulation element
- Ports – information about the element’s input and output ports

When any of these properties are selected, a summary is displayed in the help
area of the Properties pane (this facility can be disabled by unchecking *Help*
at the top of the pane).

In our case, set *Description* to *step input* and check *Description* under
*Annotations*. The attributes of the Step Input simulation element are
*Amplitude* and *Time Delay*. We will leave these with their default values of
1.0 and 0.0.

Under *Ports* there is just one port – *Port 1 (output)* and this is something
we want to modify. Expand *Port 1(output)* to reveal:

- Tag - port identifier
- Data Type - data-type for the value associated with the port
- ESL Name - a unique (within the scope of the module) name – this will be the
  variable name in the generated ESL code
- Description - a description of the particular simulation element port
- Annotations - specifies which port properties to be annotated on the diagram

Only *ESL Name*, *Description* and *Annotations* can be set/changed. Set the
*ESL Name* to *in* and select *ESL Name* for annotation. The appearance of the
Step Input Properties pane should now be as in [Figure 7](#figure_07).

Note that the Step Input annotations now appear on the block diagram.

<span id="figure_07"></span>Figure 7 - Step Input Properties (as set)

![](images/figure_07.png)

### Summer Properties

Change the ESL Name of the output port (port 3) to *error* and set the
annotation as shown in [Figure 8](#figure_08)

<span id="figure_08"></span>Figure 8 - Summer Properties

![](images/figure_08.png)

!!!note
	It is not necessary to change the ESL Names of simulation element outputs –
	the original generated name can be left unaltered. However, adopting
	meaningful names will make both the block diagram and generated code more
	easily readable.

### Constant Multiplier Properties

Select the Constant Multiplier, set its description to *controller* and check
Description under Annotations. We want to associate the Constant Multiplier
*Coefficient* attribute with the model parameter *Gain*. Expand Coefficient and
set its ESL Name to *K*. Select Source and in the drop-down box select
*Parameter*. This will set the Value attribute to *Gain*, the first compatible
model parameter.

!!!note
	The drop-down box next to Gain would allow a different parameter to be
	selected.

Under Annotations check *ESL Name* and Value. Note that this will show the
numerical value of the parameter *Gain* on the block diagram.

We can also set the ESL Name of output port (Port 2) to *u* and annotate this.
The appearance of the Constant Multiplier properties should now be as in
[Figure 9](#figure_09).

<span id="figure_09"></span>Figure 9 - Constant Multiplier Properties

![](images/figure_09.png)

### Transfer Function Properties

Select the Transfer Function in the forward path (the one not flipped in
[Figure 3](#figure_03)). This represents the plant being controlled therefore
set its description *plant* and annotate. Expand the *Transfer Function*
Attribute and type in its *Value* as *100/(s\*\*2+10\*s+100)* and annotate the
*Value*.

!!!note
	Note the use of **\*\*** for exponentiation and **\*** for multiplication.
	See section 5.1.4 of the 
	[*Development Guide*](https://www.isimsimulation.com/documents/esl-documents/ESL%208.3.1%20Development%20Guide.pdf)
	for a comprehensive definition of transfer function syntax. The syntax of
	the transfer function syntax is checked as it is entered – errors are
	indicated by an audio chime and error message in the Messages pane.

We can also set the *ESL Name* of the output port to *out (and annotate it)*.

Select the feedback path Transfer Function; give it the *Description* *sensor*;
enter its value as *1/(Tc\*s+1)* and set its output port *ESL Name feedback*.

See [Figure 10](#figure_10) and [Figure 11](#figure_11) for the Transfer
Function properties and the current appearance of the block diagram.

<span id="figure_10"></span>Figure 10 - First Transfer Function Properties

![](images/figure_10.png)

<span id="figure_11"></span>Figure 11 - Second Transfer Function Properties

![](images/figure_11.png)

You may adjust the position of an annotation on the diagram by double clicking
to select it and then dragging.

<span id="figure_12"></span>Figure 12 - Block Diagram so far

![](images/figure_12.png)

## Specifying Output

There are two main ways of specifying output from an ESL-Studio application’s
simulation:

- by placing *Display Icons* on the diagram and connecting them to the outputs
  to be displayed
- using the *Runtime Displays* from the *Simulation Execution* *Control* window
  (see [Running the Simulation](#running-the-simulation))

The main difference is that Display Icons are placed and connected during the
editing phase and therefore become part of the block diagram, whereas the
Runtime Displays lets you specify *and change* output specifications at
run-time. The Runtime Displays is the only way of specifying output
interactively when running an external ESL program, that is an ESL program
created textually, running from ESL-Studio – see the 
[Extending the Example - Textual Submodels](tutorial-04.md) section. 
We will use Display Icons.

Expand *Display Icons* in the *Elements* pane and drag a *Plot* element and a
*Table* element onto the main view area. Connect both the *Plot* and *Table*
icons to the outputs of the Step Input and the Plant Transfer Function
simulation elements. To start an instrumentation line, left click near the
centre of the display icon. Click on an output connection port to make the
join. You will see the flash of the connection port when the instrumentation
line attaches properly. The diagram should now have the appearance of [Figure
13](#figure_13).

<span id="figure_13"></span>Figure 13 - Display Icons connected

![](images/figure_13.png)

Display Icon Properties allow the specification of *Title*, *Subtitle* and
*Update *(Communication Points, Communication Points and Discontinuities or
Step Points). In the case of a Plot icon, the *Plot Style* and *X and Y-Axis*
details can be set. In the case of a Table icon, the *Output* (Window, Tab file
or CSV file) and *Table Style* (Trend or Monitor) can be set.

Generally, Step points are best for graphical output and Communication points
for tabulated output.

[Figure 14](#figure_14) shows suitable property settings for the Plot icon and
[Figure 15](#figure_15) for the Table icons in our case. It is suggested that
once you have the simulation running you experiment with different display
settings.

<span id="figure_14"></span>Figure 14 - Plot Display Icon Properties

![](images/figure_14.png)

<span id="figure_15"></span>Figure 15 - Table Display Icon Properties

![](images/figure_15.png)

## Simulation Parameters

Before running a simulation, you should review and, if necessary, change the
*Simulation Parameters*, that is the parameters that specify how the simulation
is to be run. Check *View Simulation Parameters* on the *View* menu. This will
open a second view in the main view area.

These parameters, with their default values shown in parenthesis, are listed
below:

- TSTART - initial value of T at start of run (0.0)
- TFIN - final value of T at end-of-run (10.0)
- CINT - communication interval (1.0)
- DISERR - discontinuity detection error tolerance (0.0001)
- INTERR - integration error tolerance (0.001)
- ALGO - integration algorithm (RK5).
- NSTEP - number of integration steps in CINT(1)

Accept the default values except *NSTEP* which you should change to 10 (to give
smoother graphs) as in [Figure 16](#figure_16).

<span id="figure_16"></span>Figure 16 - Simulation Parameters

![](images/figure_16.png)

## Simulation Setup

Select *View Simulation setup* from the *Simulate* menu. This will open a third
view in the main view area. Here is where data about the simulation build and
execution are specified. Check *View generated ESL* so that you will be able to
see the ESL code that will be generated from the block diagram. *Execution
Command* lets you specify *interpret* or *translate* options. In this instance
leave *Compile and Interpret* selected. This is shown in 
[Figure 17](#figure_17)

<span id="figure_17"></span>Figure 17 - Simulation Setup

![](images/figure_17.png)

## Running the Simulation

You have now created a block diagram representing the system to be simulated,
entered all the relevant data and are in a position to run the simulation. This
is initiated from *Run Simulation* on the *Simulate* menu. You will get a
dialog saying “*Application has changed – will be saved Do you want to
continue*”, click Yes.

Assuming there are no errors, the *Simulation Execution Control *window of the
ESL-SEC program will be opened – [Figure 18](#figure_18) and also a *Plot*
window and a *Trend* window corresponding to the two display icons. A fourth
view will also be opened in the main view area displaying the generated ESL
code. A summary of the successful compilation will appear in the *Messages*
pane. You may need to move the windows about to achieve a good layout.

<span id="figure_18"></span>Figure 18 - Simulation Execution Control

![](images/figure_18.png)

*Simulation Execution Control* is where the running of the simulation is
controlled. It also gives you access to *Simulation Parameters, Variables,
Runtime Displays* and *Advanced Simulation Options*.

Click *Start* to run the simulation. The appearance of ESL-Studio should now be
similar to [Figure 19](#figure_19).

ESL-Studio stays in Browsing mode until you exit running the simulation. You
may change views by clicking on "tab"s in the main view area, and generally
navigate about and inspect the application, without being allowed to change it.

<span id="figure_19"></span>Figure 19 - Results of running the Simulation

![](images/figure_19.png)

## Varying Parameter Values

Having made one run of the simulation, you will typically want to investigate
the effect of varying one or more parameter values. In ESL-Studio, any model
parameter may have its value changed at run-time. From *Simulation Execution
Control*, click the *Variables* button to open the Variables window. This gives
you access to all parameters and variables in all simulation modules.

Select *TUTORIAL1* (the name of the model in this case) from the *Modules* list
and *GAIN* from the *Variables* list. Note the details of *GAIN* displayed,
change the value from 2 to 2.5 (say) and click Apply [Figure 20](#figure_20).

<span id="figure_20"></span>Figure 20 - Variables dialog 

![](images/figure_20.png)

To re-run the model, click *Rerun* followed by *Continue* in *Simulation
Execution Control*. A second graph will appear in the plot window as in 
[Figure 21](#figure_21). Notice also a second set of values in the *Trend*
window. Note the reduced steady-state error but increased oscillation caused by
the increase in gain.

<span id="figure_21"></span>Figure 21 - New graph

![](images/figure_21.png)

You should try varying the gain further or changing the value of the feedback
time constant parameter Tc in a similar manner. Click *Rerun* followed by
*Continue* in *Simulation Execution Control* to initiate each new run.

On completion of running the model, exit running the simulation by clicking the
Exit button in *Simulation Execution Control*; click *Yes* to the message
confirming that the simulation will terminate and click *Save* to the
*Specification Changed* message (if you moved the displays).

## Using Runtime Displays

As stated at the start of the [Specifying Output](#specifying-output) section,
an alternative way of specifying output is through *Runtime Displays*, which
can be opened from *Simulation Execution Control*. Run the previous example (or
go to *Simulation Execution Control* if the simulation is still open) and click
the *Runtime Displays* button. The appearance should be as 
[Figure 22](#figure_22).

<span id="figure_22"></span>Figure 22 - Runtime Displays

![](images/figure_22.png)

Under the *Plot* tab you will see the specification of *Display Plot 1*.
Similarly, *Display Table 1* will be seen under the *Table* tab. Notice the
text *Icon Display* under the *Modules* panel indicating this output was
generated from *Display Icons*. To specify a new runtime plot, go back to the
*Plot* tab and click *New*. Accept the default name, *Plot 2*, or set a
different name. Select a Module from the left-hand panel (*TUTORIAL1* is the
model in this case) and select a *Variable* from the right-hand panel, for
example *ERROR*. Click *Add* (or double click the variable) to add it to the
*Contents* panel.

The dependent variable is pre-set as (*RESERVED*) *T*, but this can be changed
using the buttons on the right. Properties of the plot can be set from the
*Properties* button (as with the Display Icon settings). For instance, you may
set an appropriate title and subtitle and perhaps specify grid lines.

Finally click Show Display to open a plot window. In a similar manner a new
table can be specified under the Table tab. Close the Runtime Displays window
and start the simulation by clicking *Continue* (or *Restart* followed by
*Continue* if *Simulation Execution Control* was still open). The new plot
display should be as [Figure 23](#figure_23).

<span id="figure_23"></span>Figure 23 - Runtime Display Plot 2

![](images/figure_23.png)

## Offline Display Analysis

The third tab in the *Runtime Displays* window is *Prepare*. This feature
allows you to direct output to a prepare file (.dsp) for post run analysis
using the *ESL-Displays* program. You set up a prepare file in a similar manner
to Plots and Tables. Select the *Prepare* tab in *Runtime Displays* and choose
the variables to be saved ([Figure 24](#figure_24)).

<span id="figure_24"></span>Figure 24 - Prepare file specification

![](images/figure_24.png)

From Properties you can set a title; subtitle; frequency of output and a
filename ([Figure 25](#figure_25)).

<span id="figure_25"></span>Figure 25 - Prepare Properties

![](images/figure_25.png)

Click *Create Display* on the Properties window. When the simulation is run,
the prepare file will be created. If you rerun the simulation, for example with
different model parameter values, the data for multiple runs will be collected
in the prepare file.

Any prepare files that have been created can be accessed from *Post Run
Analysis…* off the *Simulate* menu. This opens *ESL-Displays* 
([Figure 26](#figure_26)). You should exit the simulation first.

!!!note
	ESL-Displays can also be started from a command prompt (terminal) –
	esl_displays – useful for analysing data outside the ESL-Studio
	environment.

<span id="figure_26"></span>Figure 26 - ESL-Displays

![](images/figure_26.png)

From the *Load* button you can load one or more prepare files. The file of
interest is selected from the *Display Files* panel (*Tutorial 1 data.dsp* in
this case) and variables for plotting from the *Variables* panel (in a similar
manner to Runtime Displays). Variables may be selected from more than one file
allowing, for example, comparisons to be made from different runs of the
application simulation or other (related) simulations. The *Export* button
allows a prepare file to be converted and saved as a readable Tab file.
Properties are set as in Runtime Displays and clicking *Plot* generates the
display ([Figure 27](#figure_27)).

<span id="figure_27"></span>Figure 27 - Prepare file display

![](images/figure_27.png)

## Further Exercises

Try replacing the Step Input simulation element with:

- a Sinusoidal Input
- a Ramp Input or
- a Square-Wave Input

and compare the outputs.
</section>
