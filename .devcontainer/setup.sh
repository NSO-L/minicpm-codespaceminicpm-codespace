#!/bin/bash
# ============================================================
# GitHub Codespaces 自动安装 MiniCPM 轻量模型
# ============================================================
set -e

echo "========================================="
echo "  正在安装 Ollama..."
echo "========================================="
curl -fsSL https://ollama.com/install.sh | sh

echo ""
echo "========================================="
echo "  正在从 123pan 下载 MiniCPM5-1B-Q4_K_M 模型..."
echo "  模型大小: 约 656MB"
echo "  下载可能需要几分钟，请耐心等待..."
echo "========================================="

# 创建模型存放目录
mkdir -p ~/.ollama/models

# 下载模型文件
curl -L -o ~/.ollama/models/MiniCPM5-1B-Q4_K_M.gguf \
  "https://webdav.123pan.cn:443/webdav/Ai%E6%A8%A1%E5%9E%8B/LLM_Models/MiniCPM5-1B-GGUF/MiniCPM5-1B-Q4_K_M.gguf"

echo ""
echo "========================================="
echo "  正在创建 Ollama 模型配置..."
echo "========================================="

# 创建 Modelfile
cat > ~/.ollama/models/MiniCPM5-1B-Q4_K_M/Modelfile << 'EOF'
FROM ./MiniCPM5-1B-Q4_K_M.gguf
TEMPLATE """{{ if .System }}<|system|>
{{ .System }}
{{ end }}<|user|>
{{ .Prompt }}
<|assistant|>
"""
PARAMETER temperature 0.7
PARAMETER top_p 0.9
PARAMETER top_k 50
EOF

# 在 Ollama 中注册模型
cd ~/.ollama/models
ollama create minicpm5-1b -f MiniCPM5-1B-Q4_K_M/Modelfile

echo ""
echo "========================================="
echo "  安装完成！"
echo "========================================="
echo ""
echo "  使用方法："
echo "    1. 在终端输入:  ollama run minicpm5-1b"
echo "    2. 开始与 MiniCPM 对话"
echo ""
echo "  API 访问（端口 11434）："
echo "    curl http://localhost:11434/api/generate -d '{"
echo '      "model": "minicpm5-1b",'
echo '      "prompt": "你好，请介绍一下你自己"'
echo "    }'"
echo ""
echo "========================================="
