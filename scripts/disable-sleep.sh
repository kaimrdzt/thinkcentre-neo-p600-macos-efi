#!/bin/sh
# 禁用系统休眠（ThinkCentre neo P600 / macOS）
# 用法：sudo sh scripts/disable-sleep.sh

set -e

if [ "$(id -u)" -ne 0 ]; then
    echo "需要 root 权限，请这样运行：sudo sh $0" >&2
    exit 1
fi

FILTER='sleep|standby|powernap|hibernatemode|womp|autopoweroff'

echo "==> 修改前的电源设置"
pmset -g | grep -E "$FILTER" || true

echo "==> 关闭自动休眠 / 待机 / 安全睡眠 / 网络唤醒"
pmset -a sleep 0 disksleep 0 powernap 0 standby 0 autopoweroff 0 hibernatemode 0 womp 0

# 短按电源键不触发睡眠；部分机型没有这个键，失败可忽略
pmset -a powerbutton 0 2>/dev/null || echo "    提示：本机 pmset 不支持 powerbutton 键，已跳过"

# 删除可能残留的休眠镜像，避免误走安全睡眠
rm -f /var/vm/sleepimage

echo "==> 修改后的电源设置"
pmset -g | grep -E "$FILTER" || true

echo
echo "完成。苹果菜单里的“睡眠”仍然会触发手动休眠，请勿点击。"
echo "显示器休眠不受影响；如需连显示器也不休眠：sudo pmset -a displaysleep 0"
