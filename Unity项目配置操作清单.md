# Unity项目配置操作清单

根据项目分析和Unity运行截图，以下是使游戏正常运行所需的所有操作步骤。

## 🔴 关键问题：缺失的预制体引用

### 问题描述
场景中存在4个 `Enemy_Skeleton` 对象显示为"Missing Prefab"，原因是预制体的GUID不匹配。

### 解决方案

#### 方法一：重新连接预制体（推荐）
1. 在Unity编辑器中打开 `Assets/Scenes/MainScene.scene`
2. 在Hierarchy面板中找到以下对象：
   - `Enemy_Skeleton`
   - `Enemy_Skeleton (1)`
   - `Enemy_Skeleton (2)`
   - `Enemy_Skeleton (3)`
3. 对于每个对象：
   - 选中对象
   - 在Inspector面板顶部，点击"Select"按钮（或右键选择"Select Prefab"）
   - 如果找不到预制体，点击"Unpack Prefab"然后重新创建预制体实例
   - 或者：删除场景中的实例，从 `Assets/Prefabs/Enemy_Skeleton.prefab` 重新拖拽到场景中

#### 方法二：批量修复（如果方法一无效）
1. 在Hierarchy中选中所有 `Enemy_Skeleton` 对象
2. 右键 → "Unpack Prefab Completely"
3. 删除这些对象
4. 从 `Assets/Prefabs/Enemy_Skeleton.prefab` 重新拖拽到场景中
5. 调整位置和属性

---

## ✅ 项目配置检查清单

### 1. Unity版本确认
- ✅ 已配置为 Unity 2022.3.30f1c1
- 确保已安装对应版本的Unity编辑器

### 2. 项目设置检查

#### 2.1 标签和图层设置
**位置：** `Edit → Project Settings → Tags and Layers`

确认以下图层已正确设置：
- Layer 6: `Ground`
- Layer 7: `Wall`
- Layer 8: `Player`
- Layer 9: `Enemy`
- Layer 10: `Sword`
- Layer 11: `Item`

确认以下排序图层（Sorting Layers）存在：
- Default
- Background
- Ground
- Wall
- Item
- Enemy
- Player

#### 2.2 物理2D设置
**位置：** `Edit → Project Settings → Physics 2D`

检查项：
- ✅ 重力设置：Y = -9.81
- ✅ 碰撞矩阵配置正确
- ✅ 查询命中触发器：已启用

#### 2.3 输入管理器
**位置：** `Edit → Project Settings → Input Manager`

确认输入按键配置正确（根据KeyCodeManager脚本需求）

---

## 🎮 场景对象配置

### 3. 核心对象检查

#### 3.1 Camera（摄像机）
**位置：** Hierarchy → `Camera`
- ✅ 确认存在
- ✅ 设置为正交模式（Orthographic）
- ✅ Size = 8.1
- ✅ 确认Cinemachine组件已正确配置（如果使用）

#### 3.2 Player（玩家）
**位置：** Hierarchy → `Player`
- ✅ 确认存在
- ✅ Layer设置为 `Player` (Layer 8)
- ✅ 确认包含以下组件：
  - `Player` 脚本
  - `Rigidbody2D`
  - `CapsuleCollider2D` 或 `BoxCollider2D`
  - `Animator`（使用 `PlayerAC.controller`）
- ✅ 确认 `PlayerManager` 可以找到Player对象

#### 3.3 PlayerManager
**位置：** Hierarchy → `PlayerManager`
- ✅ 确认存在
- ✅ 确认挂载了 `PlayerManager` 脚本
- ✅ 检查脚本中的 `player` 引用是否正确

#### 3.4 KeyCodeManager
**位置：** Hierarchy → `KeyCodeManager`
- ✅ 确认存在
- ✅ 确认挂载了 `KeyCodeManager` 脚本

#### 3.5 SkillManager
**位置：** Hierarchy → `SkillManager`
- ✅ 确认存在
- ✅ 确认挂载了以下技能脚本：
  - `Skill_Dash`
  - `Skill_Clone`
  - `Skill_ThrowSword`
  - `Skill_BlackHole`
  - `Skill_Crystal`
  - `Skill_Counter`
  - `Skill_Doge`

#### 3.6 Enemy_Skeleton（敌人）
**位置：** Hierarchy → `Enemy_Skeleton` (×4)
- ⚠️ **需要修复**：重新连接预制体（见上方"关键问题"部分）
- ✅ 修复后确认：
  - Layer设置为 `Enemy` (Layer 9)
  - 包含 `Enemy_Skeleton` 脚本
  - 包含 `Rigidbody2D`
  - 包含 `CapsuleCollider2D`
  - 包含 `Animator`（使用 `SkeletonAC.controller`）
  - 包含 `CharacterStats` 组件

#### 3.7 Grid（网格）
**位置：** Hierarchy → `Grid`
- ✅ 确认存在
- ✅ 用于Tilemap系统

#### 3.8 BackGround（背景）
**位置：** Hierarchy → `BackGround`
- ✅ 确认存在
- ✅ 确认包含 `MoveBackGround` 脚本（如果需要）

#### 3.9 Canvas（UI画布）
**位置：** Hierarchy → `Canvas`
- ✅ 确认存在
- ✅ 包含UI元素：
  - 技能树UI
  - 血条UI
  - 经验条UI
  - 背包UI
  - 其他UI组件

#### 3.10 EventSystem
**位置：** Hierarchy → `EventSystem`
- ✅ 确认存在（UI系统必需）

---

## 📦 预制体检查

### 4. 预制体资源确认

确认以下预制体存在于 `Assets/Prefabs/` 目录：
- ✅ `Enemy_Skeleton.prefab`
- ✅ `Sword.prefab`
- ✅ `BlackHole.prefab`
- ✅ `Crystal.prefab`
- ✅ `Clone.prefab`
- ✅ `ItemObject.prefab`
- ✅ `IceAndFire.prefab`
- ✅ `ThunderForShock.prefab`
- ✅ `Aimdots.prefab`
- ✅ `CraftSlot.prefab`
- ✅ `ItemSlot.prefab`

---

## 🎨 动画控制器检查

### 5. 动画控制器配置

确认以下动画控制器存在且配置正确：
- ✅ `Assets/Animations/PlayerAnimations/PlayerAC.controller`
- ✅ `Assets/Animations/SkeletonAnimations/SkeletonAC.controller`
- ✅ `Assets/Animations/SwordAnimations/SwordAC.controller`
- ✅ `Assets/Animations/CrystalAnimations/CrystalAC.controller`
- ✅ `Assets/Animations/IceAndFire/IceAndFireAC.controller`
- ✅ `Assets/Animations/ThunerForShockAnimations/ThunderAC.controller`
- ✅ `Assets/Animations/CloneAnimations/CloneAC.controller`

---

## 🔧 脚本编译检查

### 6. 脚本依赖确认

#### 6.1 必需的程序集引用
- ✅ Unity.VisualScripting（已在代码中使用）
- ✅ TextMeshPro（UI文本使用）

#### 6.2 脚本组件引用检查
打开以下脚本，确认所有公共字段的引用都已正确设置：

**Player相关：**
- `PlayerManager.cs` - 确认能找到Player对象
- `Player.cs` - 检查所有组件引用

**Enemy相关：**
- `Enemy_Skeleton.cs` - 检查所有检测点（gcPoint1, gcPoint2, wcPoint, acPoint）
- 确认Layer Mask设置正确（Ground, Wall, Player）

**Skill相关：**
- 所有Skill脚本的预制体引用
- `SkillManager.cs` - 确认所有技能组件都已添加

**UI相关：**
- 所有UI脚本的引用

---

## 🎯 运行时检查

### 7. 运行游戏前的最后检查

1. **保存场景**
   - `Ctrl + S` 保存当前场景

2. **清除控制台错误**
   - 检查Console面板
   - 修复所有编译错误
   - 检查警告信息

3. **测试运行**
   - 点击Play按钮
   - 检查以下功能：
     - ✅ 玩家可以移动
     - ✅ 玩家可以跳跃
     - ✅ 玩家可以攻击
     - ✅ 敌人可以正常生成和移动
     - ✅ UI界面正常显示
     - ✅ 技能系统正常工作
     - ✅ 背包系统正常工作

---

## 🐛 常见问题排查

### 问题1：预制体显示为Missing
**解决方案：** 见上方"关键问题"部分

### 问题2：脚本引用丢失
**解决方案：**
1. 检查脚本是否编译成功
2. 在Inspector中重新分配引用
3. 确认脚本名称和命名空间正确

### 问题3：动画不播放
**解决方案：**
1. 检查Animator组件是否正确挂载
2. 确认Animation Controller已分配
3. 检查动画状态机中的过渡条件

### 问题4：物理碰撞不工作
**解决方案：**
1. 检查Collider组件是否正确添加
2. 确认Layer Collision Matrix设置正确
3. 检查Rigidbody2D设置

### 问题5：UI不显示
**解决方案：**
1. 确认Canvas的Render Mode设置正确
2. 检查EventSystem是否存在
3. 确认UI元素的RectTransform设置正确

---

## 📝 操作优先级

### 高优先级（必须完成）
1. ⚠️ **修复Enemy_Skeleton预制体引用**（最重要）
2. ✅ 确认Unity版本匹配
3. ✅ 检查标签和图层设置
4. ✅ 确认所有核心对象存在

### 中优先级（建议完成）
5. ✅ 检查脚本引用
6. ✅ 验证动画控制器
7. ✅ 测试物理系统

### 低优先级（可选）
8. ✅ 优化性能设置
9. ✅ 调整UI布局
10. ✅ 完善游戏平衡

---

## 📚 参考资源

- Unity官方文档：https://docs.unity3d.com/
- 2D游戏开发指南：Unity 2D文档
- Cinemachine文档（如果使用）

---

**最后更新：** 根据项目当前状态生成
**Unity版本：** 2022.3.30f1c1


