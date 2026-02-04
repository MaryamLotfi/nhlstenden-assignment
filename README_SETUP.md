# Setup Instructions for Debugging Notebook

## Prerequisites

This notebook requires Anaconda/Miniconda to be installed. If you don't have it installed, follow these steps:

## Option 1: Install Miniconda (Recommended)

1. Download Miniconda for macOS:
   ```bash
   curl -O https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-x86_64.sh
   ```

2. Install Miniconda:
   ```bash
   bash Miniconda3-latest-MacOSX-x86_64.sh
   ```

3. Follow the installation prompts and restart your terminal.

## Option 2: Use Existing Conda Installation

If you already have Anaconda/Miniconda installed but it's not in your PATH:

1. Find your conda installation:
   ```bash
   which conda
   # or
   ls ~/anaconda3/bin/conda
   # or
   ls ~/miniconda3/bin/conda
   ```

2. Initialize conda in your shell:
   ```bash
   source ~/anaconda3/bin/activate  # or ~/miniconda3/bin/activate
   conda init zsh  # or conda init bash if using bash
   ```

## Setup Environment

Once conda is available, run:

```bash
# Navigate to the project directory
cd /Users/masoud.banimahd/MyProjects/puthon

# Create conda environment
conda create -n debugging_notebook python=3.10 -y

# Activate environment
conda activate debugging_notebook

# Install Jupyter Notebook
conda install -y jupyter notebook

# Install required packages
conda install -y numpy matplotlib pillow ipython
conda install -y pytorch torchvision -c pytorch
```

## Run Jupyter Notebook

```bash
# Make sure the environment is activated
conda activate debugging_notebook

# Start Jupyter Notebook
jupyter notebook
```

This will open Jupyter in your browser. Navigate to and open `debugging.ipynb`.

## Required Packages

The notebook requires the following packages:
- numpy
- torch (PyTorch)
- torchvision
- matplotlib
- pillow (PIL)
- ipython
- jupyter notebook

All packages will be installed via the conda commands above.
