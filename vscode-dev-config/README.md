# VSCode Development Configuration

## 项目结构

```
vscode-dev-config/
├─ profiles/
│  ├─ frontend/
│  │  ├─ settings.json
│  │  └─ extensions.json
│  ├─ backend/
│  │  ├─ settings.json
│  │  └─ extensions.json
│  └─ fullstack/
│      ├─ settings.json
│      └─ extensions.json
├─ scripts/
│  ├─ install-extensions.ps1
│  └─ switch-profile.ps1
├─ pyenv/
│  ├─ pyenv-version-frontend.txt
│  └─ pyenv-version-backend.txt
└─ README.md
```

## 使用说明

### Profiles（配置文件）

- **frontend/**: 前端开发配置
- **backend/**: 后端开发配置
- **fullstack/**: 全栈开发配置

每个 profile 包含：
- `settings.json`: VSCode 设置
- `extensions.json`: 推荐的扩展列表

### Scripts（脚本）

- `install-extensions.ps1`: 安装扩展的 PowerShell 脚本
- `switch-profile.ps1`: 切换配置文件的 PowerShell 脚本

### PyEnv（Python 环境）

- `pyenv-version-frontend.txt`: 前端项目的 Python 版本
- `pyenv-version-backend.txt`: 后端项目的 Python 版本

