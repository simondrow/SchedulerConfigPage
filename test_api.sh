#!/bin/bash

# API测试脚本
# 测试本地MongoDB API的所有接口

BASE_URL="http://localhost:3000"
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== API测试脚本开始 ===${NC}"
echo "测试地址: $BASE_URL"
echo ""

# 函数：打印测试结果
print_result() {
    local test_name="$1"
    local status_code="$2"
    local response="$3"
    
    if [[ $status_code -ge 200 && $status_code -lt 300 ]]; then
        echo -e "${GREEN}✓ $test_name - 成功 (状态码: $status_code)${NC}"
    else
        echo -e "${RED}✗ $test_name - 失败 (状态码: $status_code)${NC}"
    fi
    echo "响应: $response"
    echo "----------------------------------------"
}

# 函数：检查服务器是否运行
check_server() {
    echo -e "${YELLOW}检查服务器状态...${NC}"
    response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users" 2>/dev/null)
    if [[ $? -ne 0 ]]; then
        echo -e "${RED}✗ 服务器未运行或无法连接${NC}"
        echo "请确保服务器已启动: npm start"
        exit 1
    fi
    echo -e "${GREEN}✓ 服务器运行正常${NC}"
    echo ""
}

# 检查服务器状态
check_server

# 测试1: GET接口 - 获取所有用户数据
echo -e "${YELLOW}测试1: GET接口 - 获取所有用户数据${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users" "$http_code" "$response_body"

# 测试2: GET接口 - 获取特定用户的任务
echo -e "${YELLOW}测试2: GET接口 - 获取特定用户Waner的任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner" "$http_code" "$response_body"

# 测试3: GET接口 - 获取特定用户特定日期的任务
echo -e "${YELLOW}测试3: GET接口 - 获取Waner周日的任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner/day/1")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner/day/1" "$http_code" "$response_body"

# 测试4: POST接口 - 更新特定用户特定日期的任务
echo -e "${YELLOW}测试4: POST接口 - 更新Waner周日的任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users/Waner/day/1" \
  -H "Content-Type: application/json" \
  -d '{
    "tasks": ["8-9测试任务1", "8-9测试任务2", "9-10测试任务3", "10-11测试任务4"]
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users/Waner/day/1 (更新Waner周日任务)" "$http_code" "$response_body"

# 测试5: 验证更新后的数据
echo -e "${YELLOW}测试5: 验证更新后的Waner周日任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner/day/1")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner/day/1 (验证更新)" "$http_code" "$response_body"

# 测试6: POST接口 - 更新用户所有任务
echo -e "${YELLOW}测试6: POST接口 - 更新John的所有任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John",
    "tasks": {
      "1": ["8-9新任务1", "8-9新任务2"],
      "2": ["8-9新任务3", "8-9新任务4"],
      "3": ["8-9新任务5", "8-9新任务6"]
    }
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users (更新John所有任务)" "$http_code" "$response_body"

# 测试7: 验证John的更新
echo -e "${YELLOW}测试7: 验证John的更新结果${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/John")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/John (验证更新)" "$http_code" "$response_body"

# 测试8: 创建新用户
echo -e "${YELLOW}测试8: POST接口 - 创建新用户Alice${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Alice",
    "tasks": {
      "1": ["8-9晨练", "9-10学习", "10-11休息"],
      "2": ["8-9工作", "9-10会议", "10-11编程"]
    }
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users (创建新用户Alice)" "$http_code" "$response_body"

# 测试9: 验证新用户
echo -e "${YELLOW}测试9: 验证新用户Alice${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Alice")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Alice (验证新用户)" "$http_code" "$response_body"

# 测试10: 错误情况 - 无效的日期参数
echo -e "${YELLOW}测试10: 错误情况 - 无效的日期参数${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner/day/8")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner/day/8 (无效日期)" "$http_code" "$response_body"

# 测试11: 错误情况 - 不存在的用户
echo -e "${YELLOW}测试11: 错误情况 - 不存在的用户${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/NonExistentUser")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/NonExistentUser (不存在用户)" "$http_code" "$response_body"

# 测试12: 错误情况 - 缺少必需字段
echo -e "${YELLOW}测试12: 错误情况 - 缺少必需字段${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users" \
  -H "Content-Type: application/json" \
  -d '{
    "tasks": {"1": ["任务1", "任务2"]}
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users (缺少name字段)" "$http_code" "$response_body"

# 测试13: 错误情况 - 无效的tasks格式
echo -e "${YELLOW}测试13: 错误情况 - 无效的tasks格式${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users/Waner/day/1" \
  -H "Content-Type: application/json" \
  -d '{
    "tasks": "这不是数组"
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users/Waner/day/1 (无效tasks格式)" "$http_code" "$response_body"

# 测试14: 错误情况 - 错误的HTTP方法
echo -e "${YELLOW}测试14: 错误情况 - 错误的HTTP方法${NC}"
response=$(curl -s -w "\n%{http_code}" -X PUT "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "PUT /api/users (错误方法)" "$http_code" "$response_body"

# 测试15: 最终验证 - 获取所有用户数据
echo -e "${YELLOW}测试15: 最终验证 - 获取所有用户数据${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users (最终验证)" "$http_code" "$response_body"

echo -e "${BLUE}=== API测试脚本完成 ===${NC}"
echo ""
echo -e "${YELLOW}测试说明:${NC}"
echo "- 绿色 ✓ 表示测试成功"
echo "- 红色 ✗ 表示测试失败"
echo "- 状态码 200-299 表示成功"
echo "- 状态码 400+ 表示客户端错误"
echo "- 状态码 500+ 表示服务器错误"
echo ""
echo -e "${YELLOW}测试覆盖:${NC}"
echo "- 所有GET接口的正常和异常情况"
echo "- 所有POST接口的正常和异常情况"
echo "- 数据验证和错误处理"
echo "- 新用户创建和现有用户更新"
echo "- 边界条件测试"