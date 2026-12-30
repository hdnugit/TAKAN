DATASET=ImageNet_R
N_CLASS=200

# save directory
OUTDIR=outputs/${DATASET}/ImageNetR_linear

# hard coded inputs
GPUID='0'
CONFIG=configs/imnet-r_prompt_10tasks.yaml
REPEAT=3
OVERWRITE=1

# process inputs
mkdir -p $OUTDIR

python -u run.py --config $CONFIG --gpuid $GPUID --repeat $REPEAT --overwrite $OVERWRITE \
    --learner_type prompt --learner_name CODAPrompt \
    --prompt_param 100 8 0.0 \
    --log_dir ${OUTDIR}/coda-p



###############################################################


# save directory
OUTDIR=outputs/${DATASET}/ImageNetR_takan

# hard coded inputs
GPUID='0'
CONFIG=configs/imnet-r_prompt_10tasks_kac.yaml
REPEAT=3
OVERWRITE=1


# process inputs
mkdir -p $OUTDIR

python -u run.py --config $CONFIG --gpuid $GPUID --repeat $REPEAT --overwrite $OVERWRITE \
    --learner_type prompt --learner_name CODAPrompt \
    --prompt_param 100 8 0.0 \
    --log_dir ${OUTDIR}/coda-p
