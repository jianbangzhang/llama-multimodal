#!/bin/bash

export PYTHONPATH=/workspace/llama-omni/LLaMA-Omni:$PYTHONPATH
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True,max_split_size_mb:512

CUDA_VISIBLE_DEVICES=4,5 torchrun --nproc_per_node=2 run_stage2.py --s2s