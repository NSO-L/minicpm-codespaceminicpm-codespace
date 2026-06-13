# 在 GitHub Codespaces 部署 MiniCPM 轻量模型

使用 GitHub Codespaces + Ollama 部署 MiniCPM5-1B 轻量大语言模型（基于你提供的 GGUF 模型文件）。

## 模型信息

| 项目 | 详情 |
|------|------|
| **模型名称** | MiniCPM5-1B-Q4_K_M.gguf |
| **模型大小** | ~656 MB |
| **量化方式** | Q4_K_M |
| **原始来源** | 123pan WebDAV |
| **最低内存要求** | 4GB |

## 部署步骤

### 方法一：使用本项目（推荐）

1. **Fork 本仓库** 到你的 GitHub 账号
2. 打开你 Fork 的仓库页面
3. 点击绿色 **Code** 按钮 → 选择 **Open with Codespaces** → **Create codespace**
4. 等待 Codespace 启动（约 3-5 分钟），`postCreateCommand` 会自动：
   - 安装 Ollama
   - 从你的 123pan WebDAV 下载 MiniCPM 模型
   - 注册模型到 Ollama
5. 在终端输入以下命令开始对话：
   ```bash
   ollama run minicpm5-1b
   ```

### 方法二：手动安装（已有 Codespace）

如果你已有 Codespace，可以直接在终端执行：

```bash
# 1. 安装 Ollama
curl -fsSL https://ollama.com/install.sh | sh

# 2. 创建模型目录
mkdir -p ~/.ollama/models

# 3. 下载模型文件（从 123pan）
curl -L -o ~/.ollama/models/MiniCPM5-1B-Q4_K_M.gguf \
  "https://webdav.123pan.cn:443/webdav/Ai%E6%A8%A1%E5%9E%8B/LLM_Models/MiniCPM5-1B-GGUF/MiniCPM5-1B-Q4_K_M.gguf"

# 4. 创建 Modelfile
mkdir -p ~/.ollama/models/MiniCPM5-1B-Q4_K_M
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

# 5. 注册模型
cd ~/.ollama/models
ollama create minicpm5-1b -f MiniCPM5-1B-Q4_K_M/Modelfile

# 6. 开始对话
ollama run minicpm5-1b
```

## 使用方式

### 交互式对话

```bash
ollama run minicpm5-1b
```

### API 调用

Ollama 默认监听 `localhost:11434`，可通过 REST API 调用：

```bash
curl http://localhost:11434/api/generate -d '{
  "model": "minicpm5-1b",
  "prompt": "你好，请用中文介绍一下你自己",
  "stream": false
}'
```

### Python 调用示例

```python
import requests

response = requests.post(
    "http://localhost:11434/api/generate",
    json={
        "model": "minicpm5-1b",
        "prompt": "用Python写一个快速排序",
        "stream": False
    }
)
print(response.json()["response"])
```

## 常用 Ollama 命令

```bash
# 查看已安装的模型
ollama list

# 删除模型
ollama rm minicpm5-1b

# 查看模型信息
ollama show minicpm5-1b

# 修改模型参数
ollama run minicpm5-1b --temperature 0.5 --top_p 0.95
```

## WebUI 可视化界面（可选）

如果你想要一个网页界面，可以安装 Open WebUI：

```bash
# 安装 Open WebUI
pip install open-webui

# 启动（端口 3000）
open-webui serve
```

然后通过 Codespaces 的端口转发访问。

## 注意事项

- **免费额度**：GitHub 免费用户每月 120 核时、15GB 存储
- **Codespace 内存**：推荐选择 **8GB 或 16GB** 配置
- **首次下载**：模型约 656MB，需要几分钟下载时间
- **模型持久化**：Codespace 停止后模型会保留，重启无需重新下载
- **端口转发**：Ollama API (11434) 和 WebUI (3000) 已自动配置

## 费用说明

- **GitHub Codespaces 免费额度**：每月 120 核时
- **模型推理**：CPU 推理，免费用户完全够用
- **如果超出免费额度**：需要付费或等待下月刷新

## 替换为自己的模型

如果你有其他 GGUF 模型需要部署，编辑 `setup.sh` 中的下载链接即可：

```bash
curl -L -o ~/.ollama/models/YOUR_MODEL.gguf \
  "你的模型下载链接"
```
