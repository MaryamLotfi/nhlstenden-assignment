#!/bin/bash

# Setup script for Anaconda environment for debugging notebook
# Run this script after installing Anaconda/Miniconda

set -e

echo "=== Setting up Anaconda Environment for Debugging Notebook ==="

# Check if conda is available
if ! command -v conda &> /dev/null; then
    echo "ERROR: Conda is not found in PATH."
    echo ""
    echo "Please install Anaconda or Miniconda first:"
    echo "  1. Download from: https://www.anaconda.com/products/distribution"
    echo "  2. Or install Miniconda: https://docs.conda.io/en/latest/miniconda.html"
    echo ""
    echo "After installation, restart your terminal and run this script again."
    exit 1
fi

echo "Conda found: $(conda --version)"

# Initialize conda if needed
if [ -f "$HOME/anaconda3/etc/profile.d/conda.sh" ]; then
    source "$HOME/anaconda3/etc/profile.d/conda.sh"
elif [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
    source "$HOME/miniconda3/etc/profile.d/conda.sh"
elif [ -f "$(conda info --base)/etc/profile.d/conda.sh" ]; then
    source "$(conda info --base)/etc/profile.d/conda.sh"
fi

# Environment name
ENV_NAME="debugging_notebook"

# Check if environment already exists
if conda env list | grep -q "^${ENV_NAME} "; then
    echo "Environment '$ENV_NAME' already exists."
    read -p "Do you want to remove and recreate it? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "Removing existing environment..."
        conda env remove -n "$ENV_NAME" -y
    else
        echo "Using existing environment."
        conda activate "$ENV_NAME"
        echo "Environment activated. You can now run: jupyter notebook"
        exit 0
    fi
fi

# Create conda environment
echo "Creating conda environment: $ENV_NAME with Python 3.10"
conda create -n "$ENV_NAME" python=3.10 -y

# Activate environment
echo "Activating environment..."
conda activate "$ENV_NAME"

# Install Jupyter Notebook
echo "Installing Jupyter Notebook..."
conda install -y jupyter notebook

# Install required packages via conda
echo "Installing required packages..."
conda install -y numpy matplotlib pillow ipython

# Install PyTorch and torchvision
echo "Installing PyTorch and torchvision..."
conda install -y pytorch torchvision -c pytorch

# Verify installations
echo ""
echo "=== Verifying installations ==="
python -c "import numpy; print(f'NumPy: {numpy.__version__}')"
python -c "import torch; print(f'PyTorch: {torch.__version__}')"
python -c "import torchvision; print(f'Torchvision: {torchvision.__version__}')"
python -c "import matplotlib; print(f'Matplotlib: {matplotlib.__version__}')"
python -c "import PIL; print(f'Pillow: {PIL.__version__}')"
python -c "import IPython; print(f'IPython: {IPython.__version__}')"

echo ""
echo "=== Setup Complete ==="
echo ""
echo "To use the environment:"
echo "  1. Activate it: conda activate $ENV_NAME"
echo "  2. Start Jupyter: jupyter notebook"
echo "  3. Open debugging.ipynb in your browser"
echo ""
