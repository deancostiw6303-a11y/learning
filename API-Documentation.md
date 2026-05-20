# Java在线学习平台 — 接口文档

> 基础路径：`/api`
> 数据格式：JSON
> 认证方式：Header `Authorization: Bearer {token}`
> 前端代理：`/api` → `http://localhost:8000`（网关）

## 统一响应

```json
{ "code": 200, "message": "success", "data": {} }
```

## 分页响应

```json
{ "code": 200, "data": { "list": [], "total": 100, "page": 1, "size": 10 } }
```

## 错误码

| code | 含义 |
|------|------|
| 200 | 成功 |
| 400 | 参数错误 |
| 401 | 未登录/Token过期 |
| 404 | 资源不存在 |
| 500 | 服务器错误 |

---

## 一、认证模块 — `jl-auth` (:8001)

### 1.1 密码登录

```
POST /api/auth/login
```

请求：
```json
{ "account": "13800008888", "password": "123456Ab" }
```

响应：
```json
{
  "code": 200,
  "data": {
    "token": "eyJhbGciOi...",
    "refreshToken": "dGhpcyBpc...",
    "user": {
      "id": 1,
      "username": "张三",
      "phone": "138****8888",
      "avatar": null,
      "role": "USER"
    }
  }
}
```

### 1.2 验证码登录

```
POST /api/auth/login/sms
```

请求：
```json
{ "phone": "13800008888", "code": "568923" }
```

响应：同 1.1

### 1.3 发送验证码

```
POST /api/auth/send-code?phone=13800008888&scene=login
```

> scene: `login` / `register` / `reset`

响应：
```json
{ "code": 200, "message": "验证码已发送" }
```

### 1.4 注册

```
POST /api/auth/register
```

请求：
```json
{ "username": "zhangsan", "phone": "13800008888", "code": "568923", "password": "123456Ab" }
```

响应：
```json
{ "code": 200, "message": "注册成功" }
```

### 1.5 重置密码

```
POST /api/auth/reset-password
```

请求：
```json
{ "phone": "13800008888", "code": "568923", "newPassword": "654321Ab" }
```

### 1.6 退出登录

```
POST /api/auth/logout
```

响应：
```json
{ "code": 200, "message": "已退出登录" }
```

---

## 二、课程模块 — `jl-course` (:8002)

### 2.1 首页推荐

```
GET /api/courses/recommend?type=hot&limit=4
```

> type: `hot`（热门）/ `new`（最新）

响应：
```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "title": "Spring Boot 3 实战微服务架构",
      "cover": "https://xxx.jpg",
      "price": 299.00,
      "originalPrice": 599.00,
      "lessons": 48,
      "hours": 36,
      "rating": 4.9,
      "studentCount": 3268,
      "teacher": { "id": 1, "name": "李老师", "avatar": "https://xxx.jpg" }
    }
  ]
}
```

### 2.2 课程列表

```
GET /api/courses?keyword=&category=&level=&sort=&page=1&size=10
```

> sort: `default` / `newest` / `price_asc` / `price_desc` / `popular` / `rating`

响应：分页格式，list 中课程对象同 2.1

### 2.3 课程详情

```
GET /api/courses/{id}
```

响应：
```json
{
  "code": 200,
  "data": {
    "id": 1,
    "title": "Spring Boot 3 实战微服务架构",
    "cover": "https://xxx.jpg",
    "description": "课程简介...",
    "price": 299.00,
    "originalPrice": 599.00,
    "lessons": 48,
    "hours": 36,
    "rating": 4.9,
    "reviewCount": 1286,
    "studentCount": 3268,
    "suitableFor": ["有Java基础的开发者"],
    "teacher": { "id": 1, "name": "李老师", "title": "高级架构师", "intro": "..." },
    "isPurchased": false
  }
}
```

### 2.4 课程章节

```
GET /api/courses/{id}/chapters
```

响应：
```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "title": "第一章 · Spring Boot 3 快速入门",
      "lessons": [
        {
          "id": 101,
          "title": "1.1 课程介绍与学习路线",
          "duration": "12:30",
          "isFree": true,
          "isCompleted": false,
          "isLocked": false
        }
      ]
    }
  ]
}
```

### 2.5 课程评价

```
GET /api/courses/{id}/reviews?page=1&size=10
```

响应：分页格式
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "id": 1,
        "user": { "name": "刘**", "avatar": null },
        "rating": 5,
        "content": "讲的非常清晰...",
        "createdAt": "2025-12-15"
      }
    ],
    "total": 1286
  }
}
```

### 2.6 提交评价

```
POST /api/courses/{id}/reviews
```

请求：
```json
{ "rating": 5, "content": "课程内容很全面" }
```

---

## 三、学习模块 — `jl-course` (:8002)

### 3.1 获取视频地址

```
GET /api/learning/video/{lessonId}
```

响应：
```json
{
  "code": 200,
  "data": {
    "videoUrl": "https://xxx/video.m3u8",
    "duration": 2520,
    "lastPosition": 870
  }
}
```

### 3.2 上报学习进度

```
POST /api/learning/progress
```

请求：
```json
{ "courseId": 1, "lessonId": 101, "position": 870, "duration": 2520 }
```

响应：
```json
{
  "code": 200,
  "data": {
    "isCompleted": true,
    "pointsEarned": 5,
    "courseProgress": 25
  }
}
```

### 3.3 获取学习进度

```
GET /api/learning/progress/{courseId}
```

响应：
```json
{
  "code": 200,
  "data": {
    "courseId": 1,
    "totalLessons": 48,
    "completedLessons": 12,
    "progress": 25,
    "lastLessonId": 104,
    "lastPosition": 870
  }
}
```

### 3.4 标记课时完成

```
POST /api/learning/complete
```

请求：
```json
{ "courseId": 1, "lessonId": 101 }
```

响应：
```json
{ "code": 200, "data": { "pointsEarned": 5, "isCourseCompleted": false } }
```

---

## 四、订单模块 — `jl-order` (:8003)

### 4.1 创建订单

```
POST /api/orders
```

请求：
```json
{ "courseId": 1, "couponId": 3, "payMethod": "ALIPAY" }
```

响应：
```json
{
  "code": 200,
  "data": {
    "orderNo": "ORD20251220001",
    "amount": 249.00,
    "status": "PENDING",
    "payUrl": "https://pay.xxx.com/qrcode/xxx"
  }
}
```

### 4.2 订单列表

```
GET /api/orders?status=&page=1&size=10
```

> status: `PENDING` / `PAID` / `CANCELLED` / `REFUND`

响应：分页格式
```json
{
  "code": 200,
  "data": {
    "list": [
      {
        "orderNo": "ORD20251220001",
        "courseId": 1,
        "courseTitle": "Spring Boot 3 实战微服务架构",
        "courseCover": "https://xxx.jpg",
        "originalAmount": 299.00,
        "discountAmount": 50.00,
        "payAmount": 249.00,
        "payMethod": "ALIPAY",
        "status": "PAID",
        "createdAt": "2025-12-20 14:30:25"
      }
    ],
    "total": 5
  }
}
```

### 4.3 订单详情

```
GET /api/orders/{orderNo}
```

响应：
```json
{
  "code": 200,
  "data": {
    "orderNo": "ORD20251220001",
    "courseId": 1,
    "courseTitle": "Spring Boot 3 实战微服务架构",
    "courseCover": "https://xxx.jpg",
    "originalAmount": 299.00,
    "discountAmount": 50.00,
    "payAmount": 249.00,
    "couponName": "新人专享满减券",
    "payMethod": "ALIPAY",
    "status": "PAID",
    "createdAt": "2025-12-20 14:30:25",
    "paidAt": "2025-12-20 14:31:08"
  }
}
```

### 4.4 取消订单

```
PUT /api/orders/{orderNo}/cancel
```

### 4.5 申请退款

```
POST /api/orders/{orderNo}/refund
```

请求：
```json
{ "reason": "课程内容不符合预期" }
```

### 4.6 查询支付状态

```
GET /api/orders/{orderNo}/pay-status
```

响应：
```json
{ "code": 200, "data": { "status": "PAID" } }
```

---

## 五、优惠券模块 — `jl-user` (:8004)

### 5.1 可领取优惠券

```
GET /api/coupons/available
```

响应：
```json
{
  "code": 200,
  "data": [
    {
      "id": 1,
      "name": "新人专享满减券",
      "type": "FIXED",
      "amount": 50,
      "minAmount": 200,
      "stock": 328,
      "perUserLimit": 1,
      "expireDate": "2026-01-31",
      "isClaimed": true
    }
  ]
}
```

### 5.2 领取优惠券

```
POST /api/coupons/{id}/claim
```

### 5.3 我的优惠券

```
GET /api/coupons/my?status=USABLE
```

> status: `USABLE` / `USED` / `EXPIRED`

响应：
```json
{
  "code": 200,
  "data": [
    {
      "id": 3,
      "name": "新人专享满减券",
      "type": "FIXED",
      "amount": 50,
      "minAmount": 200,
      "scope": "全部课程",
      "status": "USABLE",
      "expireDate": "2026-01-31",
      "claimedAt": "2025-12-20"
    }
  ]
}
```

---

## 六、积分模块 — `jl-user` (:8004)

### 6.1 积分中心

```
GET /api/points/center
```

响应：
```json
{
  "code": 200,
  "data": {
    "balance": 2580,
    "level": 3,
    "levelName": "黄金会员",
    "nextLevelPoints": 4000,
    "monthEarned": 450,
    "monthSpent": 200,
    "isSignedToday": false
  }
}
```

### 6.2 签到

```
POST /api/points/sign-in
```

响应：
```json
{ "code": 200, "data": { "points": 10, "newBalance": 2590 } }
```

### 6.3 积分明细

```
GET /api/points/history?type=&page=1&size=10
```

> type: `SIGN` / `LEARN` / `EXCHANGE` / `ALL`

响应：分页格式
```json
{
  "code": 200,
  "data": {
    "list": [
      { "id": 1, "type": "SIGN", "description": "每日签到", "amount": 10, "balanceAfter": 2580, "createdAt": "2026-05-11 08:30" }
    ],
    "total": 50
  }
}
```

### 6.4 积分商城

```
GET /api/points/mall?category=COUPON
```

> category: `COUPON` / `VIP` / `PHYSICAL`

### 6.5 积分兑换

```
POST /api/points/exchange
```

请求：
```json
{ "mallItemId": 1 }
```

---

## 七、用户模块 — `jl-user` (:8004)

### 7.1 个人信息

```
GET /api/user/profile
```

响应：
```json
{
  "code": 200,
  "data": {
    "id": 1,
    "username": "张三",
    "phone": "138****8888",
    "avatar": null,
    "courseCount": 12,
    "learningHours": 368,
    "points": 2580,
    "createdAt": "2025-06-15"
  }
}
```

### 7.2 我的课程

```
GET /api/user/courses?status=learning
```

> status: `learning` / `completed` / `favorite`

响应：
```json
{
  "code": 200,
  "data": [
    {
      "courseId": 1,
      "title": "Spring Boot 3 实战微服务架构",
      "cover": "https://xxx.jpg",
      "totalLessons": 48,
      "completedLessons": 12,
      "progress": 25,
      "lastLesson": "1.4 自动配置原理",
      "lastStudyAt": "2025-12-20 16:00"
    }
  ]
}
```

### 7.3 修改个人信息

```
PUT /api/user/profile
```

请求：
```json
{ "username": "张三", "avatar": "https://xxx.jpg" }
```

---

## 接口统计

| 模块 | 服务 | 端口 | 接口数 |
|------|------|------|--------|
| 认证 | jl-auth | 8001 | 6 |
| 课程 | jl-course | 8002 | 6 |
| 学习 | jl-course | 8002 | 4 |
| 订单 | jl-order | 8003 | 6 |
| 优惠券 | jl-user | 8004 | 3 |
| 积分 | jl-user | 8004 | 5 |
| 用户 | jl-user | 8004 | 3 |
| **合计** | | | **33** |
