# 📝 Prompt History - 智慧健康日誌與風險評估系統

本文件記錄了在開發過程中所使用的核心 Prompt，展示了如何與 AI 協作達成高效交付。

## Phase 1: 系統規劃與資料庫設計
**User Prompt:**
> 根據「智慧健康日誌與風險評估系統」需求，直接產出核心 Entity、RESTful API 設計表以及 Data Flow 說明。請直接給出最終方案，我要立刻進入開發。

**AI Action:**
- 定義 `health_logs` 表結構。
- 設計 `GET`, `POST`, `PUT`, `DELETE` 接口。

## Phase 2: 資料庫與種子資料生成
**User Prompt:**
> 幫我生成一位使用者過去 90 天的健康日誌資料，包含睡眠時數、步數、心情分數。請刻意安排資料分佈在三種組合：①睡眠少、步數少、心情差；②數值混合普通；③睡眠足、步數多、心情好。輸出符合 health_logs 資料表結構的 SQL INSERT 語句。

**AI Action:**
- 使用 Python 腳本精準控制隨機分佈。
- 生成 90 筆 SQL INSERT 語句。

## Phase 3: 後端 Spring Boot 完整全端對接
**User Prompt:**
> 你是一位高產的 Spring Boot 3 (Java 21) 專家。請針對指定功能，一口氣完成並輸出 Entity, DTO, Repository, Service, Controller。程式碼必須完全寫出，絕對不准使用 // TODO。

**AI Action:**
- 實作分層架構。
- 整合決策樹風險判定邏輯。
- 實作全域錯誤處理 (Global Exception Handling)。

## Phase 4: 前端畫面與 API 串接
**User Prompt:**
> 你是一位精通原生網頁開發的前端工程師。請直接產出 UI 乾淨整齊的完整網頁程式碼。HTML、CSS、JS 必須分離，JS 必須使用 fetch + async/await 串接後端，並包含 Loading 狀態與錯誤顯示。

**AI Action:**
- 撰寫響應式 CSS。
- 整合 Chart.js 實現數據視覺化。
- 實作即時風險等級試算功能。

## Phase 5: 進階做法優化 (C4.5 決策樹)
**User Prompt:**
> 請針對這份種子資料，實際計算每個特徵的「資訊增益 (Information Gain)」，找出真正該優先切分的特徵與最佳門檻值。

**AI Action:**
- 進行熵與資訊增益的數學推導。
- 根據推導結果優化後端決策樹代碼。
