# 大学生竞赛信息检索工具

## 项目简介
本项目用于爬取“全国大学生创业服务网”（https://cy.ncss.cn/）上的竞赛信息，包括竞赛名称、主办单位、参赛对象、报名时间、比赛时间、详情链接等，并通过前端页面进行展示。

## 功能特性
- 爬取目标网站竞赛信息，自动提取关键字段
- 支持数据本地存储（JSON / SQLite，含时间戳）
- 前端页面展示竞赛列表，支持搜索、排序、查看详情
- 代码开源，结构清晰，本地可运行

## 项目结构
- `crawler/`：爬虫模块，负责抓取和解析竞赛信息
- `data/`：存储爬取的数据（JSON / SQLite）
- `frontend/`：前端展示页面（HTML/CSS/JS）
- `utils/`：辅助工具函数
- `main.py`：项目入口（可扩展为爬虫启动/数据更新等）
- `README.md`：项目说明文档
- `.gitignore`：忽略不必要的文件

## 技术栈
- 爬虫：Python（requests / BeautifulSoup / scrapy 可选）
- 存储：JSON / SQLite
- 前端：HTML + CSS + JavaScript

## 开源协议
MIT License

## 使用说明
详见各模块 README 或文档说明。