Revision History
================

This describes the new features that have been introduced into the
releases of ESL-Studio since v1.2.0.30.

!!! note
	Version 2.0.0.46 is the initial state in the ESL-Studio project as hosted
	on GitHub. It was based on the version 1.2.0.30 which was released with the
	ESL Simulation software in version 8.2.0 2023-03-27.


Features introduced from version 2.0.0.46 to version v2.0.1.47 - 2026-11-28
---------------------------------------------------------------------------

- Host the sources as a GitHub Python project, and host the product's webpages
  on (part of) a GitHub Pages project.
- Add extra control properties ("Call Order" and "Post Call Code") to the
  Segment Call simulation entity to further control how the call is used in
  generated ESL code.
- Update the ESL-Studio webpages, including a Revision History page and a page
  on the ESL Plotting Programs.


Features introduced from version 1.2.0.30 to version 2.0.0.46 - 2026-04-21
--------------------------------------------------------------------------

- Separate Program, with experiment, from Model and support for more than one
  Model.
- Introduce Segment diagram - each with independent set of Simulation
  Parameters.
- Add special control properties ("Frequency of calls" & "Time delay") to the
  Segment Call simulation entity used in the ESL code generation for individual
  calls.
- Allow Transfer Function simulation entity code generation optionally to
  generate differential equations in place of an ESL TRANSFER statement.
- Introduce a Function Call simulation entity.
- Add Code Insert simulation entity to support inserting ESL code elements into
  generated code for the ESL code regions (before or after other generated
  code).
- Text view/edit enhancements including support for ESL code checks,
  compilation and direct running.
- Support ESL Arrays, Matrices and Vectors types as signal lines in block
  diagrams and add extensive set of simulation entities for operations on them.
- Revise the code, installation and documentation to reflect the ESL Software
  team taking on the development of ESL-Studio
- Restructure project to be more suitable as a GitHub Python project, including
  build and versioning mechanism and documentation preparation.
