---
name: laravel-migrate-ci
description: >
  When working on a CodeIgniter‑to‑Laravel migration project, this skill
  helps Copilot generate or update a GitHub Actions workflow that runs
  tests for both frameworks, checks code quality, builds Docker images,
  and uploads artefacts. Trigger it with `/laravel-migrate-ci` when you
  need a CI pipeline for the migration or want to improve an existing one.
license: MIT
---

## 何時使用此技能
- 你的 repo 包含兩個主要目錄：`codeigniter/`（原始 CI 程式）和 `laravel/`（目標 Laravel 程式），或是你正在逐步將程式碼從 CI 移植到 Laravel。
- 你希望在每次 push / PR 時自動：
  1. 在兩個框架上跑 PHPUnit/Pest 測試（含覆蓋率）。
  2. 執行程式碼格式檢查（Laravel Pint）與靜態分析（PHPStan/Larastan）。
  3. 建置 Docker image（可選）以便後續部署。
  4. 上傳測試報告與覆蓋率作為 artefact，供後續步驟或 Codecov 使用。

## 如何使用
1. 在 Copilot Chat 或 Copilot CLI 輸入：  
   `/laravel-migrate-ci`  
   （或直接說 “給我一個 Laravel 移轉專案的 GitHub Actions CI”）。
2. Copilot 會根據 `templates/laravel-migrate-workflow.yml` 與 `scripts/scaffold-ci.sh`，
   產生或更新 `.github/workflows/laravel-migrate.yml`。
3. 若你想自行調整，編輯 `templates/laravel-migrate-workflow.yml` 或 `scripts/scaffold-ci.sh`。

## 技能內容
- **templates/laravel-migrate-workflow.yml**：一個完整的 GitHub Actions 範本，包含：
  - PHP 8.2、Composer 快取（共用於 CI 與 Laravel）。
  - MySQL 服務（供兩個框架的測試資料庫使用）。
  - 分別在 `codeigniter/` 與 `laravel/` 目錄下執行 PHPUnit（含 PCOV 覆蓋率）。
  - Laravel Pint 程式碼格式檢查（僅對 Laravel 程式碼）。
  - PHPStan 靜態分析（等級 8，僅對 Laravel 程式碼；對 CI 程式碼可改用 Psalm 或自行關閉）。
  - 可選的 Docker 建置與推送（只在 `main` 分支執行）。
  - 上傳測試結果與覆蓋率 artefact。
- **scripts/scaffold-ci.sh**：簡易 Bash 腳本，會把範本複製到 `.github/workflows/laravel-migrate.yml`（若檔案已存在則備份後覆寫），並可加入你自己的環境變數（例如 `DOCKER_REGISTRY`）。

> **提示**：如果你想讓此技能只在特定 repo 生效，將整個目錄放在 `.github/skills/laravel-migrate-ci`；若想跨專案共用，放在 `~/.copilot/skills/laravel-migrate-ci`。
