const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");
const bodyParser = require("body-parser");

const app = express();
const PORT = process.env.PORT || 3000;

// 中间件配置
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// 日志工具与中间件
const safeStringify = (data) => {
  try {
    return JSON.stringify(data, null, 2);
  } catch (err) {
    return String(data);
  }
};

app.use((req, res, next) => {
  const start = Date.now();
  console.log(`[REQ] ${req.method} ${req.originalUrl} from ${req.ip}`);

  const originalJson = res.json.bind(res);
  res.json = (body) => {
    if (req.method === "GET") {
      console.log(`[GET] ${req.originalUrl} response:\n${safeStringify(body)}`);
    }
    return originalJson(body);
  };

  res.on("finish", () => {
    console.log(
      `[RES] ${req.method} ${req.originalUrl} -> ${res.statusCode} (${
        Date.now() - start
      }ms)`
    );
  });

  next();
});

// // MongoDB远程连接（暂停）
// const MONGODB_URI =
//   "mongodb://root:l4q5cvvp@schedule-db-mongodb.ns-frrj8y2y.svc:27017";
// MongoDB本地连接
const MONGODB_URI = "mongodb://localhost:27017/scheduler";

mongoose
  .connect(MONGODB_URI, {
    useNewUrlParser: true,
    useUnifiedTopology: true,
  })
  .then(() => {
    console.log("MongoDB连接成功");
  })
  .catch((error) => {
    console.error("MongoDB连接失败:", error);
  });

// 定义用户数据模型
const userSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    unique: true,
  },
  tasks: {
    type: Map,
    of: [String],
    default: {},
  },
});

const User = mongoose.model("User", userSchema);


// 初始化示例数据
const initializeData = async () => {
  try {
    const existingUsers = await User.find();
    if (existingUsers.length === 0) {
      const sampleUsers = [
        {
          name: "Waner",
          tasks: {
            1: [
              "7点半滴眼药水",
              "7点半练反转拍",
              "7点半朗读英语背单词",
              "9-11作文课",
              "11点户外",
              "14-15练琴",
              "15点写日记",
              "16-17写作业",
              "17-18户外",
              "19点读书60页",
              "21点半抹油上床",
            ], // 周日
            2: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16-17钢琴课",
              "17点练反转拍",
              "17点写作业",
              "17点半户外",
              "18点半家教课",
              "21点半抹油上床",
            ], // 周一
            3: [
              "7点滴眼药水",
              "7点朗读语文",
              "16点户外",
              "17-19剑桥英语",
              "19点练反转拍",
              "19点练琴",
              "20-21写作业",
              "21点半抹油上床",
            ], // 周二
            4: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16点户外",
              "17点练反转拍",
              "17-18写校内作业",
              "19点-20点写家庭作业",
              "20点练琴",
              "21点半抹油上床",
            ], // 周三
            5: [
              "7点滴眼药水",
              "7点朗读语文",
              "16-17钢琴课",
              "17点练反转拍",
              "17点写校内作业",
              "17点半户外",
              "19点-20点写家庭作业",
              "21点半抹油上床",
            ], // 周四
            6: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16点户外",
              "17点练反转拍",
              "17点写作业",
              "18点家教课",
              "20点练琴",
              "21点半抹油上床",
            ], // 周五
            7: [
              "7点半滴眼药水",
              "7点半练反转拍",
              "7点半朗读语文",
              "9-10读书60页",
              "10-11户外",
              "11-12写一页字",
              "14-15练琴",
              "15点写日记",
              "16-17写作业",
              "17-18户外",
              "21点半抹油上床",
            ], // 周六
          },
        },
        {
          name: "John",
          tasks: {
            1: [
              "7点半滴眼药水",
              "7点半练反转拍",
              "7点半朗读英语背单词",
              "9-11奥数课",
              "11点户外",
              "14-15练琴",
              "15点写日记",
              "16-17写作业",
              "17-18户外",
              "19点读书60页",
              "21点半抹油上床",
            ], // 周日
            2: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16点练反转拍",
              "16点写校内作业",
              "17点钢琴课",
              "17点半户外",
              "19点写家庭作业",
              "20点家教课",
              "21点半抹油上床",
            ], // 周一
            3: [
              "7点滴眼药水",
              "7点朗读语文",
              "16点户外",
              "17点练反转拍",
              "17-18写校内作业",
              "19点-20点写家庭作业",
              "20点练琴",
              "21点半抹油上床",
            ], // 周二
            4: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16点户外",
              "17-19剑桥英语",
              "19点练反转拍",
              "19点练琴",
              "20-21写作业",
              "21点半抹油上床",
            ], // 周三
            5: [
              "7点滴眼药水",
              "7点朗读语文",
              "16点练反转拍",
              "16点写校内作业",
              "17点钢琴课",
              "17点半户外",
              "19点-20点写家庭作业",
              "21点半抹油上床",
            ], // 周四
            6: [
              "7点滴眼药水",
              "7点朗读英语背单词",
              "16点户外",
              "17点练反转拍",
              "17点写作业",
              "18点半练琴",
              "19点半家教课",
              "21点半抹油上床",
            ], // 周五
            7: [
              "7点半滴眼药水",
              "7点半练反转拍",
              "7点半朗读语文",
              "9-10读书60页",
              "10-11户外",
              "11-12写一页字",
              "14-15练琴",
              "15点写日记",
              "16-17写作业",
              "17-18户外",
              "21点半抹油上床",
            ], // 周六
          },
        },
      ];
      
      await User.insertMany(sampleUsers);
      console.log("示例数据初始化完成");
    }
  } catch (error) {
    console.error("数据初始化失败:", error);
  }
};

// GET接口 - 获取所有用户数据
app.get("/api/users", async (req, res) => {
  try {
    const users = await User.find();
    const result = {};
    
    users.forEach(user => {
      result[user.name] = {
        "任务": user.tasks
      };
    });
    
    res.json(result);
  } catch (error) {
    console.error('获取用户数据失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

// SET接口 - 根据Name字段修改任务内容
app.post("/api/users", async (req, res) => {
  try {
    const { name, tasks } = req.body;
    
    if (!name) {
      return res.status(400).json({ error: 'Name字段是必需的' });
    }
    
    const updateData = {};
    if (tasks) updateData.tasks = tasks;

    // 打印本次修改内容
    console.log(`[POST] ${req.originalUrl} modifications:\n${safeStringify({ name, ...updateData })}`);
    
    const user = await User.findOneAndUpdate(
      { name: name },
      updateData,
      { new: true, upsert: true }
    );
    
    res.json({
      message: '用户数据更新成功',
      user: {
        name: user.name,
        tasks: user.tasks
      }
    });
  } catch (error) {
    console.error('更新用户数据失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

// GET接口 - 获取特定用户的任务
app.get("/api/users/:name", async (req, res) => {
  try {
    const { name } = req.params;
    const user = await User.findOne({ name: name });
    
    if (!user) {
      return res.status(404).json({ error: '用户不存在' });
    }
    
    res.json({
      name: user.name,
      tasks: user.tasks
    });
  } catch (error) {
    console.error('获取用户任务失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

// GET接口 - 获取特定用户特定日期的任务
app.get("/api/users/:name/day/:day", async (req, res) => {
  try {
    const { name, day } = req.params;
    const dayNum = parseInt(day);
    
    if (dayNum < 1 || dayNum > 7) {
      return res.status(400).json({ error: '日期必须在1-7之间（1=周日，7=周六）' });
    }
    
    const user = await User.findOne({ name: name });
    
    if (!user) {
      return res.status(404).json({ error: '用户不存在' });
    }
    
    const dayTasks = user.tasks.get(dayNum.toString()) || [];
    
    res.json({
      name: user.name,
      day: dayNum,
      tasks: dayTasks
    });
  } catch (error) {
    console.error('获取用户日期任务失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

// POST接口 - 更新特定用户特定日期的任务
app.post("/api/users/:name/day/:day", async (req, res) => {
  try {
    const { name, day } = req.params;
    const { tasks } = req.body;
    const dayNum = parseInt(day);
    
    if (dayNum < 1 || dayNum > 7) {
      return res.status(400).json({ error: '日期必须在1-7之间（1=周日，7=周六）' });
    }
    
    if (!tasks || !Array.isArray(tasks)) {
      return res.status(400).json({ error: 'tasks字段必须是数组' });
    }

    // 打印本次修改内容
    console.log(`[POST] ${req.originalUrl} modifications:\n${safeStringify({ name, day: dayNum, tasks })}`);
    
    const user = await User.findOneAndUpdate(
      { name: name },
      { [`tasks.${dayNum}`]: tasks },
      { new: true, upsert: true }
    );
    
    res.json({
      message: '任务更新成功',
      user: {
        name: user.name,
        day: dayNum,
        tasks: user.tasks.get(dayNum.toString())
      }
    });
  } catch (error) {
    console.error('更新用户日期任务失败:', error);
    res.status(500).json({ error: '服务器内部错误' });
  }
});

// 启动服务器
app.listen(PORT, "0.0.0.0", async () => {
  console.log(`服务器运行在端口 ${PORT}`);
  await initializeData();
});

module.exports = app;
