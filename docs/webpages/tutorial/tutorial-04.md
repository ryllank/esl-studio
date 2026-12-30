<section id="tutorial-04" class="tutorial" markdown="1">
# Extending the Example - Textual Submodels

ESL-Studio supports both graphical and textual methods of system description.
In this section you will replace the graphically defined controller with a
textually defined submodel. This will introduce:

- use of the text editor
- an introduction to the ESL language

## Inserting a Textual Submodel

To illustrate the use of textual submodels, you will replace the graphically
defined PI Controller created in the previous section with the equivalent
written directly in the ESL language.

First delete the instance of PI_controller in the Model view by a right mouse
click and choosing Delete from the context menu.

!!!note
	Note that the submodel itself remains available and can be assigned to a
	submodel element at any time. To remove the submodel altogether you should
	close the submodel tab and select the option to remove the submodel from
	the application.

Select *Textual Submodel* from the *Insert* menu and select the *ESL option*.
You should see:

	SUBMODEL Txt();
	DYNAMIC
	END;

!!!note
	The alternative, File option, would allow you to navigate to a pre-existing
	file which contains the text of a submodel, the text will be displayed for
	viewing in the window – it cannot be edited. When ESL code is generated
	from the application for this case, an “Include” statement will be
	generated which provides a link to the specified file.

Edit or copy the code, replacing the default text, to create the controller
submodel as below.

	-- Embedded Text Submodel

	SUBMODEL PI_controller_esl (REAL:y := CONSTANT REAL:Kp,Ki; REAL:x);
	  REAL:int_x;
	INITIAL
	  int_x := 0.0;
	DYNAMIC
	  int_x' := x;
	  y := Kp*x + Ki*int_x;
	END PI_controller_esl ;

!!!note
	The syntax of the SUBMODEL declaration statement is checked when the text
	is committed into the application. Errors are indicated by an error message
	in the Messages panel. The submodel name cannot be "PI_controller" if the
	previous graphical submodel with that name from the 
	[Extending the Example - Graphical Submodels](tutorial-03.md) section has
	not been deleted from the application.

The lines of code are explained below:

<table>
<tbody>
<tr>
<td class="code">-- Embedded Text Submodel</td>
<td>a comment, all lines commencing with <code>--</code> are treated as such</td>
</tr>
<tr>
<td class="code">SUBMODEL PI_controller_esl(<br>
&nbsp; REAL:y := CONSTANT REAL:Kp,Ki;<br>
&nbsp; REAL:x);</td>
<td>SUBMODEL definition statement defining inputs and outputs; CONSTANT
means Kp and Ki are to be treated as attributes of the submodel</td>
</tr>
<tr>
<td class="code">&nbsp;&nbsp; REAL:int_x;</td>
<td>declares a variable to represent the integral of x</td>
</tr>
<tr>
<td class="code">INITIAL</td>
<td>start of INITIAL region </td>
</tr>
<tr>
<td class="code">&nbsp;&nbsp; int_x := 0.0;</td>
<td>initialise integral variable</td>
</tr>
<tr>
<td class="code">DYNAMIC</td>
<td>start of DYNAMIC region</td>
</tr>
<tr>
<td class="code">&nbsp;&nbsp; int_x' := x;</td>
<td>differential equation to integrate x</td>
</tr>
<tr>
<td class="code">&nbsp;&nbsp; y := Kp*x + Ki*int_x;</td>
<td>control law</td>
</tr>
<tr>
<td class="code">END PI_Controller_esl ;</td>
<td>submodel END statement</td>
</tr>
</tbody>
</table>

This simple example illustrates the basic structure of an ESL model or
submodel. Further detail of the ESL language is given in 
[The ESL Language](tutorial-05.md) section.

Return to the *Model* view and locate a *Submodel* element on the diagram
between the *Summer* and *Plant Transfer Function*, for example from the
diagram background context menu. Set the *Submodel* attribute to
*PI_controller_esl* and set the remaining attributes as for the graphical
submodel. Connect the controller submodel to the *Summer* and *Plant Transfer
Function*.

The program can be run in the same manner as before.

The advantage of being able to create textual submodels is that often some
parts of a simulation are more easily described in terms of equations rather
than by a graphical block diagram. It may be the model description has been
provided in equation form and it makes sense to enter it as-is rather than
convert it to a diagram. Also, parts of a system that are highly non-linear,
particularly if they contain discontinuities, are more naturally described
textually. ESL-Studio gives you the ability to combine graphical and textual
system descriptions. 
</section>
