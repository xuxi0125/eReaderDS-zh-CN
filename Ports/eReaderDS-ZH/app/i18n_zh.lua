-- eReaderDS 简体中文界面层（社区补丁，非上游官方）
-- 只翻译界面绘制调用；正文、书签原文、批注内容和书名/作者等用户数据不改写。
-- 阅读字体正在绘制时自动绕过，避免书名/正文里恰好出现与界面相同的英文单词被误译。
local M = {}
local catalog = require("i18n_zh_data")
local installed = false
local reading_fonts = {}
local cjk_data, cjk_fonts = nil, {}
local translate

-- 按键提示的说明词在原版里是小写短语，而且用于量宽度；由 app.hints 在测量前调用，
-- 与普通绘制文本的键空间分开，避免把恰好叫 "open"/"read" 的书名当成按钮说明。
local hints = {
    ["close"] = "关闭", ["back"] = "返回", ["open"] = "打开", ["select"] = "选择",
    ["change"] = "更改", ["options"] = "选项", ["sort"] = "排序", ["filter"] = "筛选",
    ["use"] = "使用", ["save"] = "保存", ["rename"] = "重命名", ["cancel"] = "取消",
    ["delete"] = "删除", ["remove"] = "移除", ["sync"] = "同步", ["new theme"] = "新建主题",
    ["show them"] = "显示它们", ["show finished books"] = "显示已读完的书", ["quit"] = "退出",
    ["more"] = "更多", ["get more"] = "获取更多", ["done"] = "完成", ["try again"] = "重试",
    ["go there"] = "前往", ["jump"] = "跳转", ["read"] = "阅读",
    ["read in it"] = "用它阅读", ["download"] = "下载", ["search"] = "搜索", ["search again"] = "重新搜索",
    ["start"] = "开始", ["add"] = "添加", ["remove"] = "移除", ["continue"] = "继续",
    ["yes"] = "是", ["no"] = "否", ["keep"] = "保留", ["highlight"] = "高亮",
    ["note, colour…"] = "笔记、颜色…", ["word"] = "词语", ["line"] = "行",
    ["remove its bookmark"] = "移除本页书签", ["bookmark this page"] = "为本页添加书签",
    ["text/page"] = "文字/页面", ["Anbernic button"] = "Anbernic 键",
    ["show code"] = "显示代码", ["update now"] = "立即更新", ["skip this version"] = "跳过此版本",
}

-- 菜单分组标题：原版先 :upper() 再绘制，会和书库状态徽标 "READING" 撞键。
-- 在转大写之前按原短语查译者，如 "Reading" → "阅读"、"This book" → "本书"。
function M.header(text)
    if type(text) ~= "string" then return text end
    return catalog[text] or catalog[text:upper()] or text:upper()
end

-- 按键说明专用入口：先查小写说明词，再兼容已有的常规译文/动态规则。
function M.hint(text)
    if type(text) ~= "string" then return text end
    local exact = hints[text]
    if exact then return exact end
    local page, pages = text:match("^more (%d+)/(%d+)$")
    if page then return "更多 " .. page .. "/" .. pages end
    return catalog[text] or catalog[text:sub(1, 1):upper() .. text:sub(2)] or translate(text)
end

-- 界面字体仍是原版 Gentium（拉丁字形不变）；缺字时按同一字号回退到随补丁附带的
-- Noto Sans CJK SC。只给界面字体加回退，阅读字体由 fonts.lua 自己管理。
function M.add_fallback(font, size)
    if cjk_data == nil then
        local ok, data = pcall(love.filesystem.newFileData, "ui-cjk.otf")
        cjk_data = ok and data or false
        if not ok then print("[i18n] UI CJK font unavailable: " .. tostring(data)) end
    end
    if not cjk_data then return false end
    if not cjk_fonts[size] then
        local ok, fallback = pcall(love.graphics.newFont, cjk_data, size)
        if not ok then print("[i18n] UI CJK fallback failed: " .. tostring(fallback)); return false end
        cjk_fonts[size] = fallback
    end
    local ok, err = pcall(font.setFallbacks, font, cjk_fonts[size])
    if not ok then print("[i18n] setFallbacks failed: " .. tostring(err)) end
    return ok
end

function M.set_reading_fonts(set)
    reading_fonts = {}
    if type(set) ~= "table" then return end
    for _, v in pairs(set) do
        if type(v) == "userdata" then reading_fonts[v] = true end
    end
end

-- 动态句子：全匹配后替换；每项 {Lua pattern, replacement, count}。
-- 原文语义与占位顺序保持不变；数量为 nil 表示只替换一次。
local patterns = {
    -- 版本与更新提示
    { "^eReaderDS v([%d%.]+) is available: press Start$", "eReaderDS v%1 有新版本：按 Start 更新" },
    { "^eReaderDS v([%d%.]+) is available: Settings → Help & About$", "eReaderDS v%1 有新版本：设置 → 帮助与关于" },
    { "^You have v([%d%.]+)$", "当前版本 v%1" },
    { "^Updated to v([%d%.]+)$", "已更新到 v%1" },
    { "^Update to v([%d%.]+)$", "更新到 v%1" },
    { "^Version ([%d%.]+)$", "版本 %1" },
    { "^Skipped v([%d%.]+)$", "已跳过 v%1" },
    { "^v([%d%.]+) is up to date%.?$", "v%1 已是最新版本。" },
    -- 阅读页与书架动态句子
    { "^Page (%d+) of (%d+)$", "第 %1 / 共 %2 页" },
    { "^([%d%.]+)%% read$", "已读 %1%%" },
    { "^Reading  ·  (%d+)%%$", "在读  ·  已读 %1%%" },
    { "^Finished ✓$", "已读完 ✓" },
    { "^1 page left in chapter$", "本章还剩 1 页" },
    { "^(%d+) pages left in chapter$", "本章还剩 %1 页" },
    { "^Finished! Turn the page for (.+)$", "已读完！翻去查看 %1" },
    { "^Your finished book is hidden%. Press (.+) to show it%.$", "已读完的 1 本书已隐藏。按 %1 显示。" },
    { "^Your (%d+) finished books are hidden%. Press (.+) to show them%.$", "已读完的 %1 本书已隐藏。按 %2 显示。" },
    { "^No books in this collection yet%. Show All Books %(tap the line under My Books%), press (.+) on a book, choose Add to Collection, and pick this one%.$", "这个收藏夹里还没有书。请先选择「全部书籍」（轻触「我的书架」下方那一行），在书上按 %1，选择「加入收藏夹」，再选中本收藏夹。" },
    { "^(%d+) bookmarks?  ·  (%d+) highlights?$", "%1 个书签  ·  %2 条高亮" },
    { "^Also saved in (.+)/Highlights(.*)$", "同时保存在 %1/Highlights%2" },
    { "^([%d]+) books received$", "已接收 %1 本书" },
    -- 少量拼接的状态句
    { "^Show (%d+) more%.?$", "再显示 %1 本" },
    { "^(.+) minutes ago$", "%1 分钟前" },
    { "^(.+) hours ago$", "%1 小时前" },
    { "^(.+) days ago$", "%1 天前" }
}

translate = function(text)
    local exact = catalog[text]
    if exact then return exact end
    for _, rule in ipairs(patterns) do
        local out, n = text:gsub(rule[1], rule[2], rule[3])
        if n > 0 then return out end
    end
    return text
end

function M.translate(text)
    if type(text) == "string" then return translate(text) end
    return text
end

-- 空书库说明包含本机书籍目录，整句翻译，避免翻译路径或拼接碎片。
function M.library_empty(folder, where)
    local places = {
        ["in the Files app (On My iPhone, eReaderDS)"] = "位于“文件”App（我的 iPhone ▸ eReaderDS）",
        ["on the phone's storage"] = "位于手机存储中",
        ["on the handheld's storage"] = "位于掌机存储中",
        ["on your SD card"] = "位于 SD 卡上",
    }
    where = where and places[where] or where
    return "将 .epub、.cbz 或 .txt 文件放进 " .. folder .. " 文件夹"
        .. (where and ("，" .. where) or "")
        .. "（可以放在其中的子文件夹里），或轻触「获取书籍」下载一些，也可以从手机或电脑发送过来。"
end

function M.install()
    if installed then return end
    installed = true
    local raw_print = love.graphics.print
    local raw_printf = love.graphics.printf
    love.graphics.print = function(text, ...)
        if type(text) == "string" then
            local f = love.graphics.getFont()
            if not reading_fonts[f] then text = translate(text) end
        end
        return raw_print(text, ...)
    end
    love.graphics.printf = function(text, ...)
        if type(text) == "string" then
            local f = love.graphics.getFont()
            if not reading_fonts[f] then text = translate(text) end
        end
        return raw_printf(text, ...)
    end
end

return M
