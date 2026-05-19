

set -e

# ---------- 参数 ----------
MODE=${1:-"glue"}
SCENE=${2:-"5cdEh9F2hJL"}
INPUT_DATA=${3:-"3_episode_data"}
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUTPUT_PATH="datadump/test_gpu1_${MODE}_${TIMESTAMP}"

# ---------- 路径 ----------
REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
SEEM_CKPT="./src/third_party/seem/checkpoints/seem_focall_v0.pt"
SEEM_YAML="./src/third_party/seem/configs/seem/focall_unicl_lang_demo.yaml"
CLIP_CKPT="./src/third_party/ml-mobileclip/checkpoints/mobileclip_s0.pt"

# ---------- 根据 mode 选脚本和 config ----------
case "$MODE" in
  glue)
    SCRIPT="project/habitat_A24DGS/eval_episode_glue.py"
    BASELINE_CFG="project/config/agent/hm3d_eval.yaml"
    ;;
  data_record)
    SCRIPT="project/habitat_A24DGS/eval_episode_data_record.py"
    BASELINE_CFG="project/config/agent/hm3d_eval.yaml"
    ;;
  goat)
    SCRIPT="project/habitat_A24DGS/eval_episode_goat.py"
    BASELINE_CFG="project/config/agent/hm3d_eval_goat.yaml"
    ;;
  *)
    echo "Unknown mode: $MODE. Choose from: glue / data_record / goat"
    exit 1
    ;;
esac

# ---------- GPU 设置 ----------
# GPU 1: A100 80GB PCIe（基本空闲）
export CUDA_VISIBLE_DEVICES=1
export MAGNUM_LOG=quiet
export HABITAT_SIM_LOG=quiet

# ---------- 运行 ----------
cd "${REPO_ROOT}"

echo "================================================"
echo " A24DGS Eval — yjr-develop"
echo " Mode        : ${MODE} (${SCRIPT})"
echo " Scene       : ${SCENE}"
echo " Dataset     : ${INPUT_DATA}"
echo " Output      : ${OUTPUT_PATH}"
echo " GPU (phys)  : 1 (CUDA_VISIBLE_DEVICES=1)"
echo " Start time  : $(date '+%Y-%m-%d %H:%M:%S')"
echo "================================================"

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate A24DGS

python "${SCRIPT}" \
    --scenes "${SCENE}" \
    --input_data "${INPUT_DATA}" \
    --output_path "${OUTPUT_PATH}" \
    --seem_ckpt_path "${SEEM_CKPT}" \
    --seem_yaml_path "${SEEM_YAML}" \
    --mobileclip_ckpt_path "${CLIP_CKPT}" \
    --baseline_config_path "${BASELINE_CFG}" \
    --habitat_config_path "project/config/habitat/A24DGS_hm3d.yaml"

echo "================================================"
echo " Done. Results → ${OUTPUT_PATH}"
echo " End time    : $(date '+%Y-%m-%d %H:%M:%S')"
echo "================================================"
