## Expected File Structure

```bash
.
├── data
│   ├── A24DGS_goal.json
│   ├── goal_list.json
│   ├── datasets
│   │   └── goat
│   │       └── hm3d
│   │           └── 3_episode_data
│   │               ├── val_seen.json.gz
│   │               └── content
│   │                   ├── 4ok3usBNeis.json.gz
│   │                   ├── 5cdEh9F2hJL.json.gz
│   │                   ├── Nfvxx8J5NCo.json.gz
│   │                   └── TEEsavR23oF.json.gz
│   └── scene_datasets
│       └── hm3d
│           ├── 00800-TEEsavR23oF
│           └── ...
```





## Installation

### 1. Clone codes and create Environments
```bash
# git clone our codes and switch branch to 4dgs
# cd A24DGS
# git checkout 3dgs
# git clone & cd A24DGS

# create conda env
conda create -n A24DGS python=3.9
conda activate A24DGS
```

### 2. CUDA Configuration
This project requires CUDA 11.8. Please verify your setup before proceeding.

1. **Check Version**: Run nvcc -V to check your current compiler version.

2. **Install/Switch (If needed)**:

    * Option A: install the CUDA Toolkit 11.8 directly within your Conda environment
    
        ```bash
        conda install -c "nvidia/label/cuda-11.8.0" cuda-toolkit
        ```

    * Option B (System-level): If you have CUDA 11.8 installed at /usr/local/cuda-11.8, switch using environment variables:

        ```bash
        export CUDA_HOME=/usr/local/cuda-11.8
        export PATH=${CUDA_HOME}/bin:${PATH}
        export LD_LIBRARY_PATH=${CUDA_HOME}/lib64:${LD_LIBRARY_PATH}
        ```

### 3. Install GCC/G++ 11 Compiler
```bash
conda install -c conda-forge gcc_linux-64=11 gxx_linux-64=11 sysroot_linux-64=2.17
```

check version, make sure GCC 11
```bash
x86_64-conda-linux-gnu-cc --version
x86_64-conda-linux-gnu-c++ --version
```


### 4. install dependencies
```bash
conda env update --name A24DGS --file environment.yml
pip install -r requirements.txt
conda install -c conda-forge pynput
```

### 5. install navigation agents
```bash
# Install the core package
python -m pip install -e src/A24DGS
```

### 6. install submodules

git submodule update --init --recursive 

pip install torch==2.1.2+cu118 torchvision==0.16.2+cu118 torchaudio==2.1.2+cu118 --index-url https://download.pytorch.org/whl/cu118

cd src/third_party
cd A24DGS # return to repo's root, should be changed to your own path
conda env update -f src/environment.yml

git submodule update --init --recursive src/third_party/habitat-lab
python -m pip install -e src/third_party/habitat-lab/habitat-lab

python -m pip install -e src/third_party/habitat-lab/habitat-baselines # if pip conflict, ensure numpy==1.23.5 moviepy==1.0.3
python -m pip install "git+https://github.com/facebookresearch/pytorch3d.git" # this is not neccessary if you have pytorch3d in your pip list

pip install -e src/third_party/frontier_exploration



# Training
bash run_eval.sh glue 5cdEh9F2hJL 3_episode_data

python project/habitat_lagmemo/eval_episode_glue.py \
    --scenes 5cdEh9F2hJL \
    --input_data 3_episode_data \
    --output_path datadump/my_experiment

```

