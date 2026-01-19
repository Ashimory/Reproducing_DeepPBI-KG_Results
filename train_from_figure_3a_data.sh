# out_dir="/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_reproduce_from_figure_3a_new_full/kmeans"
out_dir="/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_reproduce_from_figure_3a_new_full/random"
mkdir -p $out_dir

# Hyperparameters. Taken from PHI_train.ipynb
epochs=30
lr=0.005


pwd=$(pwd)
code_dir="/home/minh.nd/Phage_research/DeepPBI-KG/code" # the "code" folder in DeepPBI-KG's original repo
cd $code_dir

log_message() {
  local timestamp=$(date +"%Y-%m-%d %H:%M:%S")
  echo "[$timestamp] $@"
}

{
log_message "Training DeepPBI-KG"

mkdir -p $out_dir/train_results

# conda run -n DeepPBI-KG python train.py \
# --data "/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_data_process/Figure3 A/key_gene_train_set.xlsx" \
# --test "/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_data_process/Figure3 A/key_gene_test_set.xlsx" \
# --output $out_dir/train_results \
# --epoch $epochs \
# --lr $lr

conda run -n DeepPBI-KG python train.py \
--data "/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_data_process/Figure3 A/key_gene_train_set_random.xlsx" \
--test "/mnt/ndminh/DeepPBI-KG/DeepPBI-KG_data_process/Figure3 A/key_gene_test_set.xlsx" \
--output $out_dir/train_results \
--epoch $epochs \
--lr $lr

log_message Done
} 2>&1 | tee $out_dir/reproduce_from_figure_3a.log

