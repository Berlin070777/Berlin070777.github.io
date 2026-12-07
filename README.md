# Personal Resume Site (Encrypted via StatiCrypt)

本仓库部署于 GitHub Pages：[https://berlin070777.github.io/](https://berlin070777.github.io/)

## 安全架构说明
- 明文简历源码保存在本地 `src/resume.html`（已通过 `.gitignore` 严格忽略，**不会推送到公开 GitHub 仓库**）。
- 仓库根目录的 `index.html` 为经 `staticrypt`（AES-256）加密后的单文件页面，需输入访问密码后在浏览器本地解密查看。

## 本地更新与重新加密流程
1. 编辑本地 `src/resume.html` 更新简历内容；
2. 运行加密脚本重新生成根目录 `index.html`：
   ```bash
   ./scripts/encrypt.sh "你的新密码"
   ```
3. 推送到 GitHub 自动触发 GitHub Pages 更新：
   ```bash
   git add index.html && git commit -m "Update encrypted resume" && git push
   ```
