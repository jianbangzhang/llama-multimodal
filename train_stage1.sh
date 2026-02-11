#!/bin/bash


export PYTHONPATH=/workspace/llama-omni/LLaMA-Omni:$PYTHONPATH
export PYTORCH_CUDA_ALLOC_CONF=expandable_segments:True,max_split_size_mb:512

CUDA_VISIBLE_DEVICES=4,5 torchrun --nproc_per_node=2 run_stage1.py \
    --model-path pretrain/llama \
    --question-file data/data.json \
    --answer-file data/answer.json \
    --num-chunks 1 \
    --chunk-idx 0 \
    --temperature 0 \
    --conv-mode llama_3 \
    --input_type mel \
    --mel_size 128