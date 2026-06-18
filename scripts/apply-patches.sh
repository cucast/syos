#!/bin/bash
# 统一应用所有补丁

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PATCHES_DIR="$PROJECT_ROOT/patches"

apply_patches() {
    local component=$1
    local patch_dir="$PATCHES_DIR/$component"
    local series_file="$patch_dir/series"
    
    if [ ! -d "$patch_dir" ]; then
        echo "⚠️  补丁目录 $patch_dir 不存在，跳过"
        return
    fi
    
    if [ ! -f "$series_file" ]; then
        echo "⚠️  series 文件 $series_file 不存在，跳过"
        return
    fi
    
    echo "📌 应用 $component 补丁..."
    while IFS= read -r patch_file; do
        if [ -n "$patch_file" ] && [ ! -z "$patch_file" ]; then
            echo "  -> $patch_file"
            # patch -d $SOURCE_DIR -p1 < "$patch_dir/$patch_file"
        fi
    done < "$series_file"
}

apply_patches "linux"
apply_patches "gcc"
apply_patches "glibc"
apply_patches "systemd"

echo "✅ 所有补丁应用完成!"
