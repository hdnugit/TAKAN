##  TAKAN
# Out-of-Distribution Detection in Continual Learning

Official implementation of our NeurIPS 2026 [paper](https://openreview.net/pdf?id=tUbhxJCUrN):

**Out-of-Distribution Detection in Continual Learning**

<p align="center">
<img src="neurips_takan.jpg" width="90%">
</p>

## Setup and Datasets Preparation
Please follow the setup steps in [CODA-Prompt].
### Setup
 * Install anaconda: https://www.anaconda.com/distribution/
 * set up conda environment w/ python 3.8, ex: `conda create --name coda python=3.8`
 * `conda activate coda`
 * `sh install_requirements.sh`
 
### Datasets
 * Create a folder `data/`
 * **CUB200**: retrive from: https://www.kaggle.com/datasets/cyizhuo/cub-200-2011-by-classes-folder
 * **ImageNet-R**: retrieve from: https://github.com/hendrycks/imagenet-r
 * **CIFAR-100**: retrieve from: https://www.cs.toronto.edu/~kriz/cifar.html

## Training
All commands should be run under the project root directory.

```bash
sh experiments/cub.sh
sh experiments/imagenet-r.sh
sh experiments/cifar100.sh
```

The methods with a linear classifier and with TA-KAN classifier will be evaluated.

## Results
Results will be saved in a folder named `outputs/`. To get the final average accuracy, AUROC and FPR95, retrieve the final number in the file `outputs/**/results-<metric>/global.yaml`

## Citation
**If you found our work useful for your research, please cite our work**:
```
@inproceedings{takan,
  title     = {Out-of-Distribution Detection in Continual Learning},
  author    = {Udayangani, Nimeshika and Salim, Flora D. and Leckie, Christopher and Erfani, Sarah},
  booktitle = {Advances in Neural Information Processing Systems},
  year      = {2026}
}
```    

## Thanks
The code is developed based on [KAC] and [CODA-Prompt], and [Fast-KAN].

[KAC]: https://github.com/Ethanhuhuhu/KAC

[CODA-Prompt]: https://github.com/GT-RIPL/CODA-Prompt

[Fast-KAN]: https://github.com/ZiyaoLi/fast-kan
