# Reproducing_DeepPBI-KG_Results

Reproducing either figure requires the [original DeepPBI-KG repository](https://github.com/Tongqing-Wei/DeepPBI-KG) and the [DeepPBI-KG data_process repository](https://github.com/Tongqing-Wei/DeepPBI-KG_data_process). The environment I used is contained in the `DeepPBI-KG_hist.yml` file.

## Figure 3A

- Modify the output path, input data path, and path to the "code" folder of the original DeepPBI-KG repository in `train_from_figure_3a_data.sh` and run the script. The script simply runs the train script of the original DeepPBI-KG repository with the provided data.

## Figure 4

-  Modify the paths in `reproduce_deeepbi-kg_fig_4.ipynb` and run the notebook. The notebook is adapted from `Figure 4AB.py` in `DeepPBI-KG data_process`.

