# PNA Alpha/Epsilon Dihedral Angle Statistics

## Overview

This repository contains a bioinformatics workflow for calculating and analysing selected PNA backbone dihedral angles, specifically alpha and epsilon angles, from structural data.

The project was created as a university bioinformatics programming assignment and later migrated from SVN to Git while preserving version history.

The workflow combines:

- an Ada command-line program for extracting torsion angles from PDB/PDBx structural files;
- AWK-based post-processing;
- Python scripts for summary statistics and plots;
- a Makefile-based workflow for reproducible analysis.

## Main Program

The main program is:

```text
pdbx_pna_torsion_ae
```

It reads molecular structure files and extracts atom coordinates needed to calculate selected PNA backbone torsion angles.

## Features

- Reads PDB and PDBx/mmCIF structural data
- Calculates alpha and epsilon torsion angles
- Supports Amber and CHARMM atom naming
- Includes parser modules for PDB/PDBx line handling
- Includes shell-based test cases with expected outputs
- Provides a workflow for generating final angle statistics
- Produces summary statistics and PDF plots
- Includes a written report with the final analysis

## Project Structure

```text
.
├── programs/
│   └── pdbx_pna_torsion_ae.adb   # Main Ada program
├── src/
│   ├── pdb_line_parser.ads        # Parser specification
│   └── pdb_line_parser.adb        # Parser implementation
├── computation/
│   ├── workflow.mk                # Final analysis workflow
│   ├── extract_angles.awk         # Converts raw output to tabular format
│   └── plot_dihedrals.py          # Generates summary statistics and plots
├── tests/
│   ├── cases/                     # Shell test cases
│   ├── data/                      # PNA structural test data
│   └── outputs/                   # Expected test outputs
├── results/
│   ├── pna_alpha_epsilon.tsv      # Final angle table
│   ├── summary.txt                # Summary statistics
│   ├── dihedral_distributions.pdf # Alpha/epsilon distribution plots
│   └── alpha_epsilon_scatter.pdf  # Alpha vs epsilon scatter plot
├── report/
│   ├── tomkevicius3_report.tex    # Report source
│   └── tomkevicius3_report.pdf    # Final report
├── makefiles/                     # Makefile modules
├── bin/                           # Build output directory
├── .obj/                          # Ada object/build directory
├── Makefile
├── Makeconfig
└── README.md
```

## Requirements

- GNAT Ada compiler
- GNU Make
- AWK
- Python 3
- Matplotlib
- Unix-like shell environment, such as Linux, macOS, or WSL

On Ubuntu/WSL, the main dependencies can usually be installed with:

```bash
sudo apt install gnat make python3 python3-matplotlib gawk
```

## Build

To build the Ada program, run:

```bash
make
```

The executable is created in:

```text
bin/pdbx_pna_torsion_ae
```

## Running the Main Program

Show help:

```bash
./bin/pdbx_pna_torsion_ae --help
```

Run the program on a PDB file:

```bash
./bin/pdbx_pna_torsion_ae tests/data/PNA/pdbs/1HZS.pdb
```

Run the program on a PDBx/mmCIF file:

```bash
./bin/pdbx_pna_torsion_ae tests/data/PNA/cifs/1HZS.cif
```

## Running the Full Analysis Workflow

The final computational workflow is defined in:

```text
computation/workflow.mk
```

Run the full workflow with:

```bash
make -f computation/workflow.mk all
```

This creates or updates:

```text
results/pna_alpha_epsilon.tsv
results/summary.txt
results/dihedral_distributions.pdf
results/alpha_epsilon_scatter.pdf
```

## Results

The repository includes the final generated outputs:

- `results/pna_alpha_epsilon.tsv` — tabular alpha/epsilon angle data
- `results/summary.txt` — summary statistics
- `results/dihedral_distributions.pdf` — alpha and epsilon angle distributions
- `results/alpha_epsilon_scatter.pdf` — alpha/epsilon pair scatter plot
- `report/tomkevicius3_report.pdf` — final written report

## Testing

The repository includes shell-based tests in:

```text
tests/cases/
```

Expected outputs are stored in:

```text
tests/outputs/
```

If the required Ada toolchain is installed, tests can be run with:

```bash
make test
```

## Cleaning Generated Files

Remove generated object files and executables:

```bash
make clean
```

Clean final workflow outputs:

```bash
make -f computation/workflow.mk clean
```

## Data Notes

The repository includes a small set of PNA-related structural files used for the assignment and tests. The final analysis uses PDB structures listed in `computation/workflow.mk`.

## Version Control

This project was originally maintained in SVN and later migrated to Git so that the development history could be preserved and shared on GitHub.
