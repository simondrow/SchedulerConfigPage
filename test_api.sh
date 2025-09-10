#!/bin/bash

# API测试脚本
# 基于根地址: https://gfsxedxbvweg.sealosbja.site

BASE_URL="https://gfsxedxbvweg.sealosbja.site"
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}=== API测试脚本开始 ===${NC}"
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

# 测试1: GET接口 - 获取所有用户数据
echo -e "${YELLOW}测试1: GET接口 - 获取所有用户数据${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users" "$http_code" "$response_body"

# 测试2: POST接口 - 更新现有用户Waner的周日任务
echo -e "${YELLOW}测试2: POST接口 - 更新现有用户Waner的周日任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X POST "$BASE_URL/api/users/Waner/day/1" \
  -H "Content-Type: application/json" \
  -d '{
    "tasks": ["8-9测试任务1", "8-9测试任务2", "9-10测试任务3"]
  }')
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "POST /api/users/Waner/day/1 (更新Waner周日任务)" "$http_code" "$response_body"

# 测试3: GET接口 - 获取特定用户的任务
echo -e "${YELLOW}测试3: GET接口 - 获取特定用户Waner的任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner (获取Waner任务)" "$http_code" "$response_body"

# 测试4: GET接口 - 获取特定用户特定日期的任务
echo -e "${YELLOW}测试4: GET接口 - 获取Waner周日的任务${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner/day/1")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner/day/1 (获取Waner周日任务)" "$http_code" "$response_body"

# 测试5: 验证更新后的数据
echo -e "${YELLOW}测试5: 验证更新后的数据${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users (验证更新)" "$http_code" "$response_body"

# 测试6: 错误情况 - 无效的日期参数
echo -e "${YELLOW}测试6: 错误情况 - 无效的日期参数${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/Waner/day/8")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/Waner/day/8 (无效日期)" "$http_code" "$response_body"

# 测试7: 错误情况 - 不存在的用户
echo -e "${YELLOW}测试7: 错误情况 - 不存在的用户${NC}"
response=$(curl -s -w "\n%{http_code}" -X GET "$BASE_URL/api/users/NonExistentUser")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "GET /api/users/NonExistentUser (不存在用户)" "$http_code" "$response_body"

# 测试8: 错误情况 - 错误的HTTP方法
echo -e "${YELLOW}测试8: 错误情况 - 错误的HTTP方法${NC}"
response=$(curl -s -w "\n%{http_code}" -X PUT "$BASE_URL/api/users")
http_code=$(echo "$response" | tail -n1)
response_body=$(echo "$response" | head -n -1)
print_result "PUT /api/users (错误方法)" "$http_code" "$response_body"

echo -e "${YELLOW}=== API测试脚本完成 ===${NC}"
echo ""
echo "测试说明:"
echo "- 绿色 ✓ 表示测试成功"
echo "- 红色 ✗ 表示测试失败"
echo "- 状态码 200-299 表示成功"
echo "- 状态码 400+ 表示客户端错误"
echo "- 状态码 500+ 表示服务器错误"
