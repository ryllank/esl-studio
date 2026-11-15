ESL Plotting Programs
=====================

The ESL Software simulation product comes with a set of programs installed to
handle plotting.

They are:

-	plotting.exe - this is a copy of plotting_wxogl.exe (when installed)
-	plotting_wx.exe
-	plotting_wxogl.exe

There is also a program to send plot output to file as a set of plotting
commands:

-	plotting_output.exe

Note: The same set are available under Linux without the ".exe" extension.

There is also an old (obsolete) version (depending on operating system):

-	plotting_olc.exe (for Windows)
-	plotting_gtk (for Linux)

We do not recommend that you use these unless you encounter problems with the
newer programs (and please let us know).

Also, at the end of this section, there is a description of the
convertDisplayFile program.


How ESL uses these programs
---------------------------

When an ESL simulation is run, any PLOT statements will open a plotting
program window and the data specified in the PLOT statement will be shown
in that plot.

If the ESL_PLOTTING environment variable is set (which it will not be be
default) it takes that as the path to the executable for the plotting
program to be used. Otherwise it uses the executable file `plotting.exe`
(`plotting` on Linux) and looks for it on the operating system's PATH.

The ESL-SEC and ESL-Displays programs have their own built-in plot facilities,
but it is possible to set an option to make use of these external plotting
programs. In that case it works in the same way, and you can make use of
the same methods as for ESL to change the plotting program if desired.


### How to use a different plotting program

You may change which plotting program to use:

-	by renaming an executable file to `plotting.exe` (`plotting` on Linux)
	and ensuring on the path;
-	alternatively, by setting the ESL_PLOTTING environment variable to point
	to the desired plotting program.
	-	This may be done via a system environment variable or by setting
		it in a Command Prompt/console (terminal) window prior to running
		ESL in that window.

The ESL installation sets a copy of the `plotting_wxogl.exe` as the default
value `plotting.exe`. This is the fastest version suitable for run-time plots.

You may prefer to use the `plotting_wx.exe` version if you are aiming to
save or print out the plots, for example for publication, as the rendering
is slightly different.

When an ESL simulation is plotting, it streams a set of commands to the
plotting program.

The `plotting_output.exe` command is made available to output the plotting
commands to a file (one for each PLOT statement). You may wish to set this
up as above in place of a graphical plotting program, in order to see and
analyse the raw plot commands (for instance, to convert and send to another
plot utility program).


### Other inputs to the plotting programs

The graphical plotting programs support two additional ways to input plotting
commands.

The plotting programs may be invoked with a file as argument. The program
will read the file which should contain a set of plotting commands (one per
line), and display appropriately.

A menu option, View > Input, on the plotting program menu bar will open a
text entry area at the bottom of the window, and a single plotting command
may be entered there. This may be used, for instance, with the string commands
to add or change the `xytitles`, `labels` or `headers` and `footers` prior
to saving or printing a plot.

Note: A useful command is the `include` command, which allow you to input
a set of commands from a file you have prepared earlier.

The set of plotting commands is given below.


Plotting Commands
-----------------

Commands applied in sequence override previous ones, except that the use of a
star (*) for a parameter (or, in some commands, skipped later arguments) generally
implies leave the previous value as it was.


### Basic Commands

`stop`

- Stop reading commands.

`close`

- Close the plotting window.

`include <filename>`

- Take commands from the filename. The filename string must be
  enclosed in double-quotes (").

`title <header>`

- Set the window title (caption). The title string must be enclosed
  in double-quotes (").

`geometry x y width height`

- Set the window position (top left corner) and size in screen
  coordinates.
  If not all values are given, or it is not a number (for instance
  a star (*)) then the coordinate or size is left unchanged.

`refresh`

- Refresh the plot.

`clear`

- Clear the plot.


### Dataset Commands

`points <nrPoints>`

- Declare that data will be in an "array" form, that is an x-value
  and <nrPoints> y-values. There will be <nrPoints> datasets
  which all have common x-values (and so are always the same length).
  Any previous datasets will be cleared (indexing of sets begins again at 0).

`addpoints <nrPoints>`

- Declare additional datasets, and that following this command, data
  for these datasets alone will be presented in "array" form, that is
  an x-value and <nrPoints> y-values. There will be <nrPoints> additional
  datasets which all have common x-values (and so are always the same
  length).
  Any previous datasets will be retained (though no data can be added to
  them), and the new ones will be added to the plot.

`datasets <nrDatasets>`

- Declare that data will be in a "general" form, that is an x-value
  & y-value pair and (optionally) a dataset-index (range 0..<nrDatasets>-1).
  There will be <nrDatasets> datasets which each have their own (independent)
  x-values (and so may not have the same length).
  Any previous datasets will be cleared (indexing of sets begins again at 0).

`adddatasets <nrDatasets>`

- Declare additional datasets, and that following this command, data
  for these [and other] datasets will be presented in "general" form,
  that is an x-value & y-value pair and (optionally) a dataset-index.
  There will be <nrDatasets> additional datasets which have their own
  (independent) x-values (and so may not have the same length).
  Any previous datasets will be retained (though no data can be added to
  points datasets/them]), and the new ones will be added to the plot.


### Data Commands

For the "array" form, i.e. after a 'points' command:

`[ data ] <x-value> <y-value> ...`

- Update the graph with a new x value and all the y values (nrPoints of
  them).
  Note: The number of values supplied must be one more than the number of
  sets, or if less, absent <y-values> will be treated as holes.
  If a <y-value> is a star (*) then a 'hole' will be inserted.

For the "general" form, i.e. after a 'datasets' command:

`[ data ] <x-value> <y-value> [ <dataset-index> ]`

- Update the graph with a new <x-value> <y-value> pair in the
  <dataset-index> dataset. Sets are indexed from zero. If no <dataset-index>
  is given (or it is invalid), the current one (initially zero) is used.
  The current dataset-index is changed (to <dataset-index>) by this command.
  If the <dataset-index> is a plus (+) then the current dataset-index is
  incremented, and cycles back to 0 to increment the last dataset.
  If the <y-value> is a star (*) then a 'hole' will be inserted.


### Axes Commands

`axes <xMin> <xMax> <yMin> <yMax>`

- Set x & y axes min and max values.
  If a value is a star (*) then the default axis mechanism is used.

`xaxis <min> <max> <autoScale> <nDivs> <originPlacement <grid> <log>`

- Set x-axis properties. They are:
  - the min and max values (see also "axes"),
  - whether to autoScale the axis when data points go beyond the
    max and min (0=don't, 1=do auto-scale)
  - the number of divisions to show on the axis (0=auto, 1=no mark(=1 division), 2=1 mark),
  - the placement of the origin (0=Auto, 1=Zero, 2=Min, 3=Max),
  - the display of the grid (0=do not show grid, 1=display grid),
  - display axis logarithmically (0=linear axis, 1=logarithmic axis)
  If a value is a star (*) then the axis property is left unchanged.

`yaxis <min> <max> <autoScale> <nDivs> <originPlacement <grid> <log>`

- Set y-axis properties. They are:
  - the min and max values (see also "axes"),
  - whether to autoScale the axis,
  - the number of divisions to show on the axis,
  - the placement of the origin (0=Auto, 1=Zero, 2=Min, 3=Max),
  - the display of the grid (0=do not show grid, 1=display grid),
  - display axis logarithmically (0=linear axis, 1=logarithmic axis)
  If a value is a star (*) then the axis property is left unchanged.


### Strings Commands

`headers [ <header> ... ]`

- Set the headers. The strings must be enclosed in
  double-quotes (").
  If a star (*) is used then the header is left unchanged.
  If no strings are given the headers are cleared.

`footers [ <footer> ... ]`

- Set the footers. The strings must be enclosed in
  double-quotes (").
  If a star (*) is used then the footer is left unchanged.
  If no strings are given the footers are cleared.

`xytitles [ <x-title> <y-title> ]`

- Set the x & y axis titles. The strings must be enclosed in
  double-quotes ("). A null string ("") for either axis title
  suppresses that axis title.
  If no strings are given the axis titles are cleared.

`labels [ <y-label> ... ]`

- Set labels for each dataset. The strings must be enclosed in
  double-quotes ("). A null string ("") in the set of labels
  suppresses that label.
  If a star (*) is used then the label is left unchanged.
  If no strings are given the labels are cleared.


### Styles Commands

`styles <y-plot-style> ...`

- Set the plot style for each dataset. The <y-plot-style> can be:
  1 = plot solid line between points
  2 = plot symbol at points
  3 = plot solid line between and symbol at points.
  If a star (*) is used then the plot style is left unchanged.
  If no styles are given all plot styles return to the defaults.


The convertDisplayFile program
------------------------------

The convertDisplayFile program plots or converts an ESL display file
(i.e. either a prepare (.dsp) or tabulate (.tab) file) to another format.

	Usage: convertDisplayFile [option] ESL-display-file [output-file]
	where option:
	[none] - convert ESL-display-file a prepare or tabulate file to the opposite
	-csv   - convert the ESL-display-file to a comma separated values file
	-tsv   - convert the ESL-display-file to a tab separated values file
	-plot  - plot the ESL-display-file (any output-file is ignored)

To plot a display file use the option '-plot' without an output file.
This is usually done for a prepare file but will also work for a
tabulate file.

To change the format from a prepare file to a tabulate file, or vice
versa, use no option. To convert a display file into a textual format
suitable for importing in to other programs, such as spreadsheet
applications (e.g. Microsoft Excel or LibreOffice Calc) the options
'-csv' and '-tsv' may used to create 'comma separated values' or 'tab
separated values' output files.
