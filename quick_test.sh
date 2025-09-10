#!/bin/bash

# 快速API测试脚本
BASE_URL="https://gfsxedxbvweg.sealosbja.site"

echo "=== 快速API测试 ==="
echo "测试地址: $BASE_URL"
echo ""

# 测试GET接口
echo "1. 测试GET接口..."
curl -X GET "$BASE_URL/api/users" | jq '.' 2>/dev/null || curl -X GET "$BASE_URL/api/users"
echo ""

# 测试POST接口
echo "2. 测试POST接口 - 更新Waner..."
curl -X POST "$BASE_URL/api/users" \
  -H "Content-Type: application/json" \
  -d '{"name": "Waner", "activities": ["快速测试活动"], "courses": ["快速测试课程"]}' | jq '.' 2>/dev/null || curl -X POST "$BASE_URL/api/users" \
  -H "Content-Type: application/json" \
  -d '{"name": "Waner", "activities": ["快速测试活动"], "courses": ["快速测试课程"]}'
echo ""

# 验证更新
echo "3. 验证更新结果..."
curl -X GET "$BASE_URL/api/users" | jq '.' 2>/dev/null || curl -X GET "$BASE_URL/api/users"
echo ""

echo "=== 快速测试完成 ==="

