# Security Policy / 安全策略

## 报告漏洞 / Reporting a vulnerability

如果你发现安全漏洞，请**不要**公开提交 Issue 或 PR。请通过 GitHub 的私密漏洞报告功能（仓库 **Security** 标签页 → **Report a vulnerability**）私下报告。
If you find a security vulnerability, please **do not** open a public issue or pull request. Report it privately through GitHub private vulnerability reporting (repository **Security** tab → **Report a vulnerability**).

请在报告中说明受影响的文件、复现步骤和可能的影响；请勿附带任何真实凭据。
Please describe the affected files, reproduction steps, and possible impact; do not include any real credentials.

## 零凭据 / 零令牌策略 / Zero credentials / secrets policy

本仓库及其所有分支不得包含任何密码、访问令牌、SSH 私钥、API 密钥或其他机密信息。任何意外提交的机密都应视为已泄露并立即吊销。
This repository and all of its branches must never contain passwords, access secrets, SSH private keys, API keys, or other secrets. Any accidentally committed secret must be treated as compromised and revoked immediately.

贡献者请勿在 PR、Issue 或讨论中粘贴凭据或私人链接。
Contributors must not paste credentials or private links into PRs, issues, or discussions.

## PR 审核策略 / Pull request review policy

- 所有 Pull Request 必须经过代码所有者（见 `.github/CODEOWNERS`）审核后才能合并。
  All pull requests must be reviewed by the code owner (see `.github/CODEOWNERS`) before merging.
- 外部贡献不能直接推送到任何分支。
  External contributors cannot push directly to any branch.
- 来自 fork 的 PR 所触发的工作流以只读权限运行，且不会获得仓库机密。
  Workflows triggered by pull requests from forks run with read-only permissions and receive no repository secrets.
- 证明类 PR 会被检查：构建无错误，且不使用 `sorry`、`native_decide` 或自定义公理。
  Proof PRs are checked to build without errors and to avoid `sorry`, `native_decide`, and custom axioms.
