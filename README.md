# Zybo Z7 Hardware Repository

## Zybo Z7-10 Petalinux Demo

## Project Overview

This repository contains a Vivado example project for using PCAM in a PetaLinux environment on the Zybo Z7-10.

The design was extracted and reorganized to include only the PCAM-related IP from Digilent's official Zybo Z7 hardware repository, based on the `20/Petalinux/master` branch below:

https://github.com/Digilent/Zybo-Z7-HW/tree/20/Petalinux/master

In other words, this project is a simplified hardware example focused on PCAM support for PetaLinux rather than the full upstream hardware design.

## Notes

- Target board: Zybo Z7-10
- Main purpose: Vivado hardware example for PCAM use in PetaLinux
- Upstream reference: Digilent `Zybo-Z7-HW` repository, `20/Petalinux/master` branch
- Scope: PCAM-related IP only, separated from the original project

For more information on the Zybo Z7, see its [Resource Center](https://reference.digilentinc.com/reference/programmable-logic/zybo-z7/start) on the Digilent Wiki.

For more information on the Zybo Z7-10 Petalinux Demo, including setup instructions, visit its [Demo Page](https://reference.digilentinc.com/reference/programmable-logic/zybo-z7/demos/petalinux) on the Digilent Wiki.

For instructions on how to use this repository with git, and for additional documentation on the submodule and branch structures used, please visit [Digilent FPGA Demo Git Repositories](https://reference.digilentinc.com/reference/programmable-logic/documents/git) on the Digilent Wiki. Note that use of git is not required to use this demo. Digilent recommends the use of project releases, for which instructions can be found in the demo wiki page, linked above.

Note: This repository is intended as a focused Vivado hardware example. If you need the complete upstream project and related collateral, use the original Digilent repository and branch referenced above.
