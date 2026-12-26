MODEL_REPO="models/HarmenWessels/Ministral-3-8B-Instruct-int4-symg128-ov" # Fill relative path of models here
hf download "$MODEL_REPO" --local-dir "$PWD/$MODEL_REPO" --dry-run