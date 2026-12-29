# psych 1.0.4 源码文件 × 官方 exe 逐文件内容比对

官方侧只能拿到二进制，因此“内容一致”用两级证据判定：
1. **方法名集合**：该文件里所有 `function` 名是否与官方 exe 里同名类的方法名集合完全相等；
2. **字符串字面量命中**：文件里的字符串字面量（会编进二进制）在官方 exe 中是否 100% 找得到。

两条都满足记为 **A 级**，只有方法名满足记为 **B 级**（说明作者改过字面量/逻辑），部分满足 **C 级**，官方没有该类 **D 级**。

| 等级 | 文件数 | 行数 | 含义 |
|---|---|---|---|
| A | 11 | 1082 | 名称+字面量全一致，可直接当作官方源码 |
| B | 19 | 2709 | 方法名全一致，字面量有缺失 → 被改过 |
| C | 59 | 24881 | 方法名部分交集 |
| D | 68 | 23964 | 官方无此类（删掉/改名/拆包） |

合计 157 个 .hx / 52,636 行，其中 **A 级 11 个文件、1082 行（占 2.1% 行数）**。

## A 级文件（内容层最可信的一批）

| 文件 | 行数 | 字面量命中 |
|---|---|---|
| `backend.Controls` | 166 | 12/12 |
| `backend.CustomFadeTransition` | 79 | 0/0 |
| `backend.InputFormatter` | 227 | 33/33 |
| `backend.ui.PsychUITab` | 89 | 0/0 |
| `objects.AttachedText` | 31 | 0/0 |
| `objects.BGSprite` | 34 | 0/0 |
| `objects.CheckboxThingie` | 64 | 9/9 |
| `objects.HealthIcon` | 65 | 7/7 |
| `options.GraphicsSettingsSubState` | 97 | 15/15 |
| `psychlua.ModchartAnimateSprite` | 26 | 0/0 |
| `psychlua.TextFunctions` | 204 | 39/39 |

其中 6 个带字面量且 100%% 命中的：`backend.Controls` 12/12、`backend.InputFormatter` 33/33、`psychlua.TextFunctions` 39/39、`options.GraphicsSettingsSubState` 15/15、`objects.CheckboxThingie` 9/9、`objects.HealthIcon` 7/7 —— 这些文件的字符串在官方 exe 里一个不缺，是同源强证据。

## B 级文件（方法全在，字面量被改）

| 文件 | 行数 | 字面量命中 |
|---|---|---|
| `backend.Rating` | 53 | 4/4 |
| `objects.AttachedSprite` | 48 | 1/1 |
| `objects.Bar` | 153 | 1/1 |
| `objects.MenuItem` | 39 | 1/3 |
| `objects.MusicPlayer` | 371 | 8/10 |
| `objects.StrumNote` | 172 | 19/20 |
| `objects.TypedAlphabet` | 92 | 1/2 |
| `options.BaseOptionsMenu` | 506 | 13/14 |
| `options.GameplaySettingsSubState` | 128 | 38/39 |
| `options.ModSettingsSubState` | 191 | 10/14 |
| `options.VisualsSettingsSubState` | 298 | 51/57 |
| `psychlua.CallbackHandler` | 65 | 0/5 |
| `psychlua.DebugLuaText` | 22 | 1/1 |
| `psychlua.DeprecatedFunctions` | 161 | 33/34 |
| `psychlua.FlxAnimateFunctions` | 75 | 4/4 |
| `states.ErrorState` | 49 | 2/2 |
| `states.editors.content.ChartingGridSprite` | 135 | 1/1 |
| `states.stages.objects.DadBattleFog` | 30 | 1/1 |
| `substates.ResetScoreSubState` | 121 | 4/5 |

## 全量数字

- psych 1.0.4 共 157 个 .hx / 52,636 行；与官方同名的类 132 个。
- 方法名集合完全相等：**31 个类 / 30 个文件**；其中字面量也全命中 **11 个文件（1,082 行）**。
- 字符串字面量：3,970 条，命中 2,636 条（**66.4%**）。
- 官方独有 888 类、8,162 方法名（87.5%）无源码可对。

## 结论

源码文件级能确认“内容一致”的就是这 **11 个文件 / 1,082 行**（A 级），加上 B 级 19 个文件 2,709 行属“结构对得上但内容被改”。
其余 127 个文件（49,845 行）已被作者重构或删除，只能靠反编译逐方法重建。
