# 🔎 Elasticsearch + IK

一個基於 Elasticsearch 8.12.0 + kibana + IK 中文分詞 的 Docker compose

支援功能： 
- IK 繁體中文分詞  
- Docker Compose 一鍵啟動
- kibana UI 交互

---

# 📦 技術棧

| 技術 | 版本 |
|------|------|
| Elasticsearch | 8.12.0 |
| IK Analyzer | 8.12.0 |
| kibana | 8.12.0 |
| Docker Compose | v2 |

---

# 🚀 啟動專案

## 1. 啟動 Docker (自動 build IK image)

```bash
docker compose up -d --build
```

## 2. 確認 Elasticsearch 正常
```bash
curl http://localhost:9200
```

## 3. 運行 kibana
打開 http://localhost:5601/



## 4. 進入 Dev Tool
路徑： http://localhost:5601/app/dev_tools#/console

## 5. 測試分詞器 確認 IK 繁中正常
<img width="1438" height="773" alt="image" src="https://github.com/user-attachments/assets/59504d16-1b6b-4293-b410-8664b0b181d2" />

## ６. 創立 INDEX 及 Mapping
```bash
PUT article
{
  "mappings": {
    "properties": {
      "title": {
        "type": "text",
        "analyzer": "ik_smart"
      },
      "content": {
        "type": "text",
        "analyzer": "ik_smart"
      }
    }
  }
}
```
## 7. 塞入假資料
```bash
POST article/_bulk
{ "index": {} }
{ "title": "Elasticsearch 入門教學", "content": "這篇文章介紹 Elasticsearch 的基本概念與使用方式。" }
{ "index": {} }
{ "title": "Docker 容器實戰", "content": "使用 Docker 建立 Elasticsearch 與 Kibana 的開發環境。" }
{ "index": {} }
{ "title": "Spring Boot 整合 Elasticsearch", "content": "教你如何在 Spring Boot 專案中整合 Elasticsearch。" }
{ "index": {} }
{ "title": "IK 分詞器介紹", "content": "IK 分詞器適合中文搜尋與分詞處理。" }
{ "index": {} }
{ "title": "中文搜尋最佳實務", "content": "如何優化中文搜尋效果與提高搜尋精準度。" }
{ "index": {} }
{ "title": "微服務架構設計", "content": "介紹微服務架構與服務拆分原則。" }
{ "index": {} }
{ "title": "Redis 快取應用", "content": "使用 Redis 提升系統效能與減少資料庫壓力。" }
{ "index": {} }
{ "title": "MySQL 索引原理", "content": "了解 B+Tree 結構與資料庫索引設計。" }
{ "index": {} }
{ "title": "Kibana 視覺化教學", "content": "透過 Kibana 分析與展示搜尋資料。" }
{ "index": {} }
{ "title": "全文搜尋技術解析", "content": "深入探討全文搜尋與反向索引機制。" }
{ "index": {} }
{ "title": "雲端部署實戰", "content": "將應用程式部署到雲端環境的最佳方法。" }
{ "index": {} }
{ "title": "Java 多執行緒設計", "content": "理解 Thread、ThreadLocal 與併發控制。" }
{ "index": {} }
{ "title": "API 設計原則", "content": "設計易於維護與擴充的 RESTful API。" }
{ "index": {} }
{ "title": "資料庫優化技巧", "content": "減少慢查詢與優化 SQL 效能。" }
{ "index": {} }
{ "title": "搜尋排序與權重", "content": "調整搜尋權重提升使用者體驗。" }
{ "index": {} }
{ "title": "Docker Compose 教學", "content": "使用 docker compose 建立多服務應用。" }
{ "index": {} }
{ "title": "Linux 基本指令", "content": "常見 Linux 指令與系統管理技巧。" }
{ "index": {} }
{ "title": "CI/CD 自動化部署", "content": "利用 GitHub Actions 建立自動化流程。" }
{ "index": {} }
{ "title": "JSON 資料格式介紹", "content": "理解 JSON 結構與資料交換格式。" }
{ "index": {} }
{ "title": "分散式系統基礎", "content": "介紹分散式架構與一致性模型。" }
{ "index": {} }
{ "title": "負載平衡機制", "content": "如何利用 Nginx 實現流量分配。" }
{ "index": {} }
{ "title": "系統效能監控", "content": "透過監控工具觀察系統健康狀態。" }
{ "index": {} }
{ "title": "Elasticsearch 進階查詢", "content": "使用 bool query 與 multi match 查詢。" }
{ "index": {} }
{ "title": "搜尋關鍵詞優化", "content": "優化關鍵詞策略提升搜尋效果。" }
{ "index": {} }
{ "title": "資料備份與還原", "content": "Elasticsearch snapshot 備份機制介紹。" }
{ "index": {} }
{ "title": "權限控管設計", "content": "建立安全的使用者權限管理系統。" }
{ "index": {} }
{ "title": "分詞測試案例", "content": "測試 IK 分詞器對繁體中文的支援效果。" }
{ "index": {} }
{ "title": "搜尋高亮顯示", "content": "使用 highlight 功能標示搜尋結果。" }
{ "index": {} }
{ "title": "資料同步策略", "content": "實現資料同步與即時更新機制。" }
{ "index": {} }
{ "title": "全文索引實作", "content": "完整示範全文索引與查詢流程。" }
```
## 7. 查詢功能測試
``` bash
GET article/_search
{
  "query": {
    "multi_match": {
      "query": "介紹",
      "fields": ["title", "content"]
    }
  }
}
```

<img width="1435" height="780" alt="image" src="https://github.com/user-attachments/assets/18dd3cca-f9a9-4143-bf48-57387759d0b0" />

