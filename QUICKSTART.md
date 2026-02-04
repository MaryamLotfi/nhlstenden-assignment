# Quick Start Guide

## Step 1: Install Anaconda/Miniconda (if not already installed)

If you don't have Anaconda or Miniconda installed:

**Option A: Install Miniconda (Lightweight)**
```bash
# Download
curl -O https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-x86_64.sh

# Install
bash Miniconda3-latest-MacOSX-x86_64.sh

# Follow prompts, then restart terminal
```

**Option B: Install Anaconda (Full Distribution)**
- Download from: https://www.anaconda.com/products/distribution
- Follow installation instructions

## Step 2: Run Setup Script

```bash
cd /Users/masoud.banimahd/MyProjects/puthon
bash setup_conda.sh
```

This will:
- Create a conda environment named `debugging_notebook`
- Install Python 3.10
- Install Jupyter Notebook
- Install all required packages (numpy, torch, torchvision, matplotlib, pillow, ipython)

## Step 3: Start Jupyter Notebook

```bash
# Activate the environment
conda activate debugging_notebook

# Start Jupyter Notebook
jupyter notebook
```

This will open Jupyter in your default web browser.

## Step 4: Open the Notebook

In the Jupyter interface:
1. Navigate to the `debugging.ipynb` file
2. Click on it to open
3. You can now run the cells and work on the debugging exercises

## Manual Setup (Alternative)

If you prefer to set up manually:

```bash
# Create environment
conda create -n debugging_notebook python=3.10 -y

# Activate environment
conda activate debugging_notebook

# Install packages
conda install -y jupyter notebook numpy matplotlib pillow ipython
conda install -y pytorch torchvision -c pytorch

# Start Jupyter
jupyter notebook
```

## Troubleshooting

**If conda command is not found:**
- Make sure Anaconda/Miniconda is installed
- Restart your terminal
- Or initialize conda: `source ~/anaconda3/bin/activate` (or `~/miniconda3/bin/activate`)

**If packages fail to install:**
- Make sure you have internet connection
- Try: `conda update conda` first
- For PyTorch, you may need to specify the correct channel: `conda install -y pytorch torchvision -c pytorch`

**If Jupyter doesn't open in browser:**
- Check the terminal output for the URL
- Copy the URL (usually http://localhost:8888) and paste in your browser
