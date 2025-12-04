# 漫画阅读器

[English](README_EN.md)

一个使用 Flutter 构建的通用漫画阅读器应用。

## 功能特性

- 🏠 **首页** - 浏览热门、最新和推荐漫画
- 📚 **书库** - 管理收藏和阅读历史
- 🔍 **搜索** - 按标题、标签和筛选条件搜索漫画
- 📖 **阅读器** - 多种阅读模式（垂直、水平、条漫）
- ⬇️ **下载** - 下载章节以供离线阅读
- 👤 **用户账户** - 登录、收藏同步和头像自定义
- 🌙 **主题** - 支持亮色/暗色模式
- 🌐 **国际化** - 多语言支持（英文、中文）

## 快速开始

### 环境要求

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

### 配置

在运行应用之前，需要配置您的 API 服务器地址：

**方式一：环境变量（推荐）**

```bash
flutter run --dart-define=API_BASE_URL=https://your-api-server.com
```

**方式二：直接修改代码**

编辑 `lib/core/network/dio_provider.dart` 并设置您的 API 地址：

```dart
const String apiBaseUrl = 'https://your-api-server.com';
```

### 安装

```bash
# 获取依赖
flutter pub get

# 生成代码（freezed、json_serializable 等）
dart run build_runner build --delete-conflicting-outputs

# 运行应用
flutter run
```

### 构建

```bash
# Android APK
flutter build apk --release --dart-define=API_BASE_URL=https://your-api-server.com

# iOS
flutter build ios --release --dart-define=API_BASE_URL=https://your-api-server.com
```

## 项目结构

```
lib/
├── core/
│   ├── network/        # API 客户端、模型、Dio 配置
│   ├── storage/        # 本地存储、偏好设置
│   ├── router/         # 导航路由
│   └── theme/          # 应用主题
├── features/
│   ├── home/           # 首页、搜索
│   ├── library/        # 书库、收藏
│   ├── manga_details/  # 漫画详情页
│   ├── reader/         # 章节阅读器
│   ├── download/       # 下载管理器
│   ├── auth/           # 用户认证
│   └── settings/       # 应用设置
└── l10n/               # 本地化
```

## API 接口要求

本应用需要兼容的后端 API。API 应实现以下接口：

- `GET /api/manga` - 获取漫画列表（分页）
- `GET /api/manga/{id}` - 获取漫画详情
- `GET /api/manga/{id}/chapters` - 获取章节列表
- `GET /api/chapters/{id}` - 获取章节图片
- `POST /api/auth/login` - 用户登录
- `POST /api/auth/register` - 用户注册
- `GET /api/user/favorites` - 获取用户收藏
- `POST /api/favorites/{mangaId}` - 添加收藏
- `DELETE /api/favorites/{mangaId}` - 取消收藏

## 免责声明

本项目是一个开源的漫画阅读器客户端，仅提供阅读功能的技术实现，**不提供、不存储、不托管任何漫画内容**。

- 应用中显示的所有内容均来自用户自行配置的第三方服务器
- 用户需自行确保所访问内容的合法性，并遵守当地法律法规
- 开发者不对用户通过本应用访问的任何内容承担责任
- 本项目仅供学习和技术研究使用

使用本软件即表示您已阅读并同意以上条款。如您不同意，请勿使用本软件。

## 许可证

本项目仅供学习和个人使用。

## 贡献

欢迎贡献代码！请随时提交 Pull Request。
