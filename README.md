# 面向网络犯罪的AI溯源与电子数据取证分析平台

## 项目简介

本平台采用前端 Vue、后端 Django 的 B/S 架构，集成 AI 数据挖掘算法、电子数据解析引擎、网络行为分析技术、数据库存储技术与法律法规合规校验模块，形成可运行的原型系统并完成验证。

## 功能模块

### 1. 多源电子数据统一接入解析
- 支持电信通话记录、交易流水、社交聊天记录、服务器日志等多种数据源
- 统一的数据接入规范与解析流程
- 自动字段映射与标准化处理
- 数据结构化、可检索与可追溯

### 2. AI驱动涉案线索智能挖掘
- 面向电信诈骗、网络赌博场景的线索挖掘
- 可疑话术、异常交易模式自动识别
- 涉案账号与关键关联对象抽取
- 输出可复核的线索清单与证据定位结果

### 3. 犯罪链路智能溯源追踪
- 构建"人员—账号—资金—设备—网络地址"等多维关联图谱
- 链路补全与关联追踪
- 全链路溯源展示
- 清晰呈现团伙层级与关联关系

### 4. 电子数据取证合规校验
- 数据导入、解析、分析、导出等关键环节合规校验
- 内置《网络安全法》《刑事诉讼法》相关取证规范
- 取证过程留痕、数据完整性校验
- 自动生成合规校验报告

### 5. 涉案资金流向可视化分析
- 交易流水结构化解析与资金路径梳理
- 识别资金拆分、转移、归集等典型流转特征
- 可视化图表呈现资金走向
- 快速定位资金最终去向与关键中转节点

### 6. 可疑网络行为实时监测预警
- 持续监控通讯、交易等行为
- 识别网络赌博投注行为、电信诈骗话术特征
- 异常行为模式识别
- 预警提示与可审计的预警证据

### 7. 取证报告自动生成
- 基于溯源结果、线索明细、资金流向与合规校验结论
- 标准化报告模板
- 一键导出功能
- 提升取证工作成果输出效率与一致性

## 技术栈

### 后端
- Django 4.2.7
- Django REST Framework
- Celery (异步任务)
- Redis (消息队列)
- NetworkX (图谱分析)
- Pandas (数据处理)

### 前端
- Vue 3
- Vue Router
- Vuex
- Element Plus
- ECharts (数据可视化)
- Axios (HTTP客户端)

## 项目结构

```
.
├── backend/                 # Django后端
│   ├── cybercrime_platform/  # 项目配置
│   ├── data_import/          # 数据导入解析模块
│   ├── ai_mining/            # AI线索挖掘模块
│   ├── traceability/         # 智能溯源追踪模块
│   ├── compliance/           # 合规校验模块
│   ├── fund_analysis/        # 资金流向分析模块
│   ├── behavior_monitor/     # 行为监测预警模块
│   └── report_generator/     # 报告生成模块
├── frontend/                 # Vue前端
│   ├── src/
│   │   ├── views/            # 页面组件
│   │   ├── api/              # API接口
│   │   ├── router/           # 路由配置
│   │   └── store/            # 状态管理
│   └── public/
└── README.md
```

## 安装与运行

### 后端设置

1. 创建虚拟环境：
```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
```

2. 安装依赖：
```bash
pip install -r requirements.txt
```

3. 数据库迁移：
```bash
python manage.py migrate
```

4. 创建超级用户：
```bash
python manage.py createsuperuser
```

5. 运行开发服务器：
```bash
python manage.py runserver
```

### 前端设置

1. 安装依赖：
```bash
cd frontend
npm install
```

2. 运行开发服务器：
```bash
npm run serve
```

3. 构建生产版本：
```bash
npm run build
```

## API接口

### 数据导入
- `GET /api/data-import/sources/` - 获取数据源列表
- `POST /api/data-import/sources/` - 创建数据源
- `POST /api/data-import/sources/{id}/parse/` - 解析数据源

### AI线索挖掘
- `GET /api/ai-mining/tasks/` - 获取挖掘任务列表
- `POST /api/ai-mining/tasks/` - 创建挖掘任务
- `POST /api/ai-mining/tasks/{id}/execute/` - 执行挖掘任务
- `GET /api/ai-mining/clues/` - 获取线索列表

### 智能溯源
- `GET /api/traceability/tasks/` - 获取溯源任务列表
- `POST /api/traceability/tasks/` - 创建溯源任务
- `POST /api/traceability/tasks/{id}/execute/` - 执行溯源任务
- `GET /api/traceability/tasks/{id}/graph/` - 获取关联图谱

### 资金分析
- `GET /api/fund-analysis/tasks/` - 获取分析任务列表
- `POST /api/fund-analysis/tasks/` - 创建分析任务
- `GET /api/fund-analysis/tasks/visualization/` - 获取可视化数据

### 行为监测
- `GET /api/behavior-monitor/tasks/` - 获取监测任务列表
- `POST /api/behavior-monitor/tasks/{id}/run/` - 执行监测
- `GET /api/behavior-monitor/alerts/` - 获取预警列表

### 合规校验
- `GET /api/compliance/checks/` - 获取检查记录
- `POST /api/compliance/reports/generate/` - 生成合规报告

### 报告生成
- `GET /api/report/reports/` - 获取报告列表
- `POST /api/report/reports/create_comprehensive/` - 创建综合分析报告
- `POST /api/report/reports/{id}/export_word/` - 导出Word文档

## 使用说明

1. **数据导入**：在"数据导入"页面上传数据文件，选择数据源类型，系统会自动解析数据。

2. **线索挖掘**：创建AI挖掘任务，选择任务类型（电信诈骗检测、网络赌博检测等），执行任务后查看挖掘出的线索。

3. **智能溯源**：创建溯源任务，指定起始实体，系统会构建关联图谱并展示溯源路径。

4. **资金分析**：创建资金分析任务，系统会追踪资金流向并生成可视化图表。

5. **行为监测**：创建监测任务，系统会实时监测可疑行为并生成预警。

6. **合规校验**：对数据源进行合规性检查，生成合规报告。

7. **报告生成**：基于分析结果生成综合分析报告，可导出为Word文档。

## 注意事项

1. 确保已安装Redis服务（用于Celery任务队列）
2. 生产环境请修改Django的SECRET_KEY
3. 建议使用PostgreSQL等生产级数据库替代SQLite
4. 前端开发服务器默认运行在8080端口，后端API运行在8000端口

## 许可证

本项目仅供学习和研究使用。
