# Zybo Z7 Hardware Repository

## Zybo Z7-10 Petalinux Demo

## Project Overview

This repository contains a Vivado example project for using PCAM in a PetaLinux environment on the Zybo Z7-10.

The design was extracted and reorganized to include only the PCAM-related IP from Digilent's official Zybo Z7 hardware repository, based on the `20/Petalinux/master` branch below:

https://github.com/Digilent/Zybo-Z7-HW/tree/20/Petalinux/master

In other words, this project is a simplified hardware example focused on PCAM support for PetaLinux rather than the full upstream hardware design.

## Creating the Vivado Project

Initialize the repository and submodules first:

```bash
git submodule update --init --recursive
```

Open the matching Vivado version for this project, then use the Tcl console to create the project from `scripts/checkout.tcl`.

Basic checkout:

```tcl
set argv ""
source ./scripts/checkout.tcl
```

Checkout and launch the build immediately:

```tcl
set argv "-b"
source ./scripts/checkout.tcl
```

You can also pass optional arguments supported by the script, for example:

```tcl
set argv "-r <repo_path> -x <xpr_path> -v <vivado_version> -b -no-block"
source ./scripts/checkout.tcl
```

## Important: Configure Board Files Before Checkout

This repository uses the board part `digilentinc.com:zybo-z7-10:part0:1.1`.

Vivado must be able to find the corresponding Digilent board files before running `checkout.tcl`. If `board.repoPaths` is not configured correctly, project creation can fail with a `board_part definition was not found` error.

Before sourcing `checkout.tcl`, register your local Digilent `board_files` path in the Vivado Tcl console:

```tcl
set_param board.repoPaths [list "C:/path/to/vivado-boards/new/board_files"]
get_board_parts *zybo-z7-10*
```

Make sure `get_board_parts` shows `digilentinc.com:zybo-z7-10:part0:1.1` before continuing.

The `board_files` directory is not automatically configured by this repository. Install or copy the Digilent board files separately, then point Vivado to that location manually.

## PetaLinux Camera Setup

After booting PetaLinux, confirm the media graph first:

```bash
media-ctl -d /dev/media0 -p
```

To initialize the Pcam 5C pipeline for 1920x1080 at 15 fps:

```bash
width=1920
height=1080
rate=15

media-ctl -d /dev/media0 -V '"ov5640 2-003c":0 [fmt:UYVY/'"$width"x"$height"'@1/'"$rate"' field:none]'
media-ctl -d /dev/media0 -V '"43c60000.mipi_csi2_rx_subsystem":1 [fmt:UYVY/'"$width"x"$height"' field:none]'
v4l2-ctl -d /dev/video0 --set-fmt-video=width="$width",height="$height",pixelformat='YUYV'
```

To capture frames from the camera:

```bash
yavta -c14 -f YUYV -s "$width"x"$height" -F /dev/video0
```

Source:

- Digilent Zybo Z7 PetaLinux demo page
- Section: `Taking pictures using V4L2 and the Pcam 5C`
- https://digilent.com/reference/programmable-logic/zybo-z7/demos/petalinux?srsltid=AfmBOorm56WRxjJ4nZTR7aCoKohyIvJhX6fQ9UPIXASjrGJM15nRiW8h

## Notes

- Target board: Zybo Z7-10
- Main purpose: Vivado hardware example for PCAM use in PetaLinux
- Upstream reference: Digilent `Zybo-Z7-HW` repository, `20/Petalinux/master` branch
- Scope: PCAM-related IP only, separated from the original project

For more information on the Zybo Z7, see its [Resource Center](https://reference.digilentinc.com/reference/programmable-logic/zybo-z7/start) on the Digilent Wiki.

For more information on the Zybo Z7-10 Petalinux Demo, including setup instructions, visit its [Demo Page](https://reference.digilentinc.com/reference/programmable-logic/zybo-z7/demos/petalinux) on the Digilent Wiki.

For instructions on how to use this repository with git, and for additional documentation on the submodule and branch structures used, please visit [Digilent FPGA Demo Git Repositories](https://reference.digilentinc.com/reference/programmable-logic/documents/git) on the Digilent Wiki. Note that use of git is not required to use this demo. Digilent recommends the use of project releases, for which instructions can be found in the demo wiki page, linked above.

Note: This repository is intended as a focused Vivado hardware example. If you need the complete upstream project and related collateral, use the original Digilent repository and branch referenced above.
