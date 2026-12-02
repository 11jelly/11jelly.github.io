---
title: "LangChain 智能体学习路线"
date: 2026-12-02
description: "从基础概念到企业级实战，分四个阶段搭建 LangChain 智能体知识体系。"
tags: ["LangChain", "AI", "Agent"]
---

这是一份给自己定的 LangChain 智能体学习路线，边学边更新。每完成一个阶段就回来打个勾。

## 阶段一：基础概念（第 1 课）

- 理解 LLM 应用开发的基本范式：Prompt → Model → Output
- 掌握 LangChain 的核心抽象：Model I/O、Chains、Memory、Retrieval
- 跑通第一个 Demo：接入大模型 API，完成一次带记忆的对话

**产出**：一个能在命令行对话的简易聊天机器人。

## 阶段二：核心组件（第 2 课）

- **Models**：聊天模型与文本模型的区别，温度、max_tokens 等参数调优
- **Prompts**：PromptTemplate、ChatPromptTemplate、少样本示例
- **Memory**：ConversationBufferMemory 等记忆机制的原理与取舍
- **Retrieval**：文档加载 → 切分 → 向量化 → 检索（RAG 基础）

**产出**：给自己的笔记库做一个检索问答原型。

## 阶段三：Agent 与工具调用（第 3 课）

- Agent 的工作原理：思考 → 选择工具 → 观察 → 再思考
- Tool 的定义与自定义：让模型能查天气、读文件、调 API
- ReAct 范式与 AgentExecutor 的使用
- 常见坑：工具描述写不清导致选错工具、循环调用

**产出**：一个能自动调用工具的智能体 Demo。

## 阶段四：企业级实战

- 全栈集成：FastAPI 后端 + LangChain 链路 + Vue3 前端
- 工程化：配置管理、错误重试、日志与可观测性
- 部署：Docker 容器化，前后端分离上线
- 安全：API Key 不进代码，改用环境变量

**产出**：一个可上线的完整智能体应用（如 smart-chat 项目）。

## 进度记录

| 阶段 | 状态 | 完成日期 |
|------|------|----------|
| 阶段一 | 进行中 | - |
| 阶段二 | 未开始 | - |
| 阶段三 | 未开始 | - |
| 阶段四 | 未开始 | - |
