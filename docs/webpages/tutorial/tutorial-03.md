<section id="tutorial-03" class="tutorial" markdown="1">
# Extending the Example - Graphical Submodels

In this section you will be shown how to extend the example that you created in
the previous section. This will introduce:

- graphically defined submodels

The simple control system example introduced in the 
[Simple Example](tutorial-02.md) section used, in effect, a "proportional"
control law (represented by the *Constant Multiplier* element in the forward
path. Suppose you wanted to use a "proportional plus integral" control law.
This could be achieved by replacing the Constant Multiplier with a submodel.

!!!note
	There is in fact a standard PI control element to be found on the Library
	(Linear) branch of the Elements pane. Building one from first principles is
	simply being used to illustrate the general procedure for creating
	submodels.

## Defining a Graphical Submodel

First create two new *Parameters:* *Kp* and *Ki* in a similar manner to *Gain*
and *Tc* in [Setting Properties](tutorial-02.md#setting-properties). Give *Kp*
a value of *2.0* and leave *Ki* with a value of zero ([Figure 28](#figure_28)).

<span id="figure_28"></span>Figure 28 - New Parameters

![](images/figure_28.png)

Select *Insert Submodel Diagram* from the *Insert* menu. This will open a new
view – *Submodel Sub* in the main view area. Change the *ESL Name* to
*PI_controller* (say) and set the *Description* to *PI Controller*. Annotate
these two attributes. Leave *ESL Type* as *submodel* ([Figure 29](#figure_29))
The alternative *ESL Types* are *segment* and *external segment* – more on
these later.

<span id="figure_29"></span>Figure 29 - Submodel Properties

![](images/figure_29.png)

The control law to be represented by the submodel is:

*y* = *K**p* × *x*+*K**i* × ∫*x*

where *x* is the input error signal, *y* is the output actuation signal to the
plant and *Kp* and *Ki* are parameters.

Drag three *Real Input Argument* elements and one *Real Output Argument*
element from the Input/Output branch of the Elements pane into the submodel
view (in the main view area) for the submodel’s inputs and output. Build the
rest of the submodel using simulation elements from the *Common Elements*
branch as shown in [Figure 30](#figure_30). Note the sign change of one of the
*Summer* input ports – by double clicking it or changing it in its Properties.

<span id="figure_30"></span>Figure 30 - Graphical PI Controller submodel

![](images/figure_30.png)

View the properties of the *Input* and *Output* *Arguments* elements. Set the
value of *Tag-name for input* values for the three inputs to *Ki*, *x* and *Kp*
respectively. In the case of *Ki* and *Kp*, check the value of *Attribute*.
This will make these two inputs into attributes of the submodel rather than
wired inputs. Set the *Tag-name for output* value to *y*. See example of
Properties for *Input Argument Ki* in [Figure 31](#figure_31).

<span id="figure_31"></span>Figure 31 - Attributes of Real Input set as an Attribute

![](images/figure_31.png)

Return to the *Model tutorial1* view and delete the *Constant Multiplier* and
drag a *Submodel* element from the *Extra* branch of *Elements* in its place.
From the *Submodel* attribute drop-down list select *PI_controller* (that is
the one you have just constructed). Annotate *Submodel*. Under the *Ki*
attribute, select *Parameter* as *Source* and choose *Ki* as value. Choose to
annotate *Source* and *Value*. Repeat for the *Kp* attribute. The *Submodel
Parameters* should now be as [Figure 32](#figure_32).

<span id="figure_32"></span>Figure 32 - Submodel Parameters

![](images/figure_32.png)

Connect the *PI_controller* between the *Summer* and *Plant Transfer Function*
as in [Figure 33](#figure_33). The modified model with a graphical submodel is
now complete and you could *Save As* with a different name.

<span id="figure_33"></span>Figure 33 - Simple example with PI Controller

![](images/figure_33.png)

## Running the Modified Model

Run the simulation from the *Simulate&gt;Run Simulation* menu as before and
click *Start* in *Simulation Execution Control*. Since the proportional gain,
*Kp* has a value of *2.0* and the integral gain, *Ki* has a value of zero, the
results should be identical to the previous model. Try changing *Kp* and *Ki*
to different values from the *Variables* button, for example: *Kp=1.0* and
*Ki=0.5*. You should then see the effect of the integral control action
([Figure 34](#figure_34)).

<span id="figure_34"></span>Figure 34 - Output with Kp=1.0 and Ki=0.5.

![](images/figure_34.png)

It is important to understand that the *PI_controller* submodel element on the
main diagram represents an "instance", or call of the submodel not the submodel
itself. That is, further Submodel elements can be dragged onto the diagram and
have their definitions set to *PI_controller*. 
</section>
