### 做为服务运行
```shell
redbean.com -vv
# 打开网页 http://127.0.0.1:8080/help.txt 查看手册
```

### 做为脚本运行
```shell
#!/usr/bin/env redbean -i # 可做完脚本运行
./help.lua # 会跟 redis 交互
./redbean.lua # 使用 socket 访问 redis info
```

### 外部的库文件
- json.lua
- funs.lua
- redis.lua
- lodash.lua
