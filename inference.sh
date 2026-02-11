#!/bin/bash


export PYTHONPATH=/workspace/llama-omni/LLaMA-Omni:$PYTHONPATH
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True,max_split_size_mb:512


python3 inference.py