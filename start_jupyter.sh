#!/bin/bash

# Script to start Jupyter Notebook with the debugging_notebook environment

source $HOME/miniconda3/etc/profile.d/conda.sh
conda activate debugging_notebook

cd /Users/masoud.banimahd/MyProjects/puthon

echo "Starting Jupyter Notebook..."
echo "The notebook will open in your browser."
echo "Press Ctrl+C to stop the server."
echo ""

jupyter notebook
