#!/bin/bash

# Setup script for debugging notebook environment

set -e

echo "=== Setting up Anaconda Environment for Debugging Notebook ==="

# Check if conda is available
if ! command -v conda &> /dev/null; then
    echo "Conda not found. Installing Miniconda..."
    
    # Download and install Miniconda
    MINICONDA_URL="https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-x86_64.sh"
    INSTALLER_PATH="$HOME/miniconda_installer.sh"
    
    echo "Downloading Miniconda..."
    curl -L "$MINICONDA_URL" -o "$INSTALLER_PATH"
    
    echo "Installing Miniconda..."
    bash "$INSTALLER_PATH" -b -p "$HOME/miniconda3"
    
    # Initialize conda
    source "$HOME/miniconda3/bin/activate"
    conda init zsh
    
    # Clean up installer
    rm "$INSTALLER_PATH"
    
    echo "Miniconda installed successfully!"
    echo "Please restart your terminal or run: source ~/.zshrc"
else
    echo "Conda found: $(conda --version)"
    source "$(conda info --base)/etc/profile.d/conda.sh"
fi

# Create conda environment
ENV_NAME="debugging_notebook"
echo "Creating conda environment: $ENV_NAME"
conda create -n "$ENV_NAME" python=3.10 -y

# Activate environment
echo "Activating environment..."
conda activate "$ENV_NAME"

# Install required packages
echo "Installing required packages..."
conda install -y jupyter notebook numpy matplotlib pillow ipython
conda install -y pytorch torchvision -c pytorch

echo ""
echo "=== Setup Complete ==="
echo "To activate the environment, run:"
echo "  conda activate $ENV_NAME"
echo ""
echo "To start Jupyter Notebook, run:"
echo "  jupyter notebook"
echo ""
echo "Then open debugging.ipynb in your browser"
