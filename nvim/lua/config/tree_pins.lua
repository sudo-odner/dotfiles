local M = {}
local directory = vim.fn.stdpath("state") .. "/neo-tree-pins"
local cache = {}

local function filename(root)
    return directory .. "/" .. vim.fn.sha256(root) .. ".json"
end

local function load(root)
    if cache[root] then
        return cache[root]
    end
    local file = filename(root)
    local data = { pinned = {}, order = {} }
    if vim.fn.filereadable(file) == 1 then
        local saved = vim.json.decode(table.concat(vim.fn.readfile(file)))
        if saved.pinned then
            data = saved
        else
            data.pinned = saved -- Original format was a map of paths to true.
        end
    end
    cache[root] = data
    return data
end

local function group(item)
    local name = item.name or vim.fs.basename(item.path)
    if name:sub(1, 1) == "." then
        return 1
    end
    return item.type == "directory" and 2 or 3
end

function M.compare(a, b)
    local root = require("neo-tree.sources.manager").get_state("filesystem").path
    if root and a.parent_path and a.parent_path == b.parent_path then
        local data = load(root)
        if data.pinned[a.path] ~= data.pinned[b.path] then
            return data.pinned[a.path] == true
        end
        local order = data.order[a.parent_path]
        if order and order[a.path] ~= order[b.path] then
            return (order[a.path] or math.huge) < (order[b.path] or math.huge)
        end
    end
    local left, right = group(a), group(b)
    if left ~= right then
        return left < right
    end
    if require("neo-tree").config.sort_case_insensitive then
        return a.path:lower() < b.path:lower()
    end
    return a.path < b.path
end

function M.icon(_, node, state)
    if load(state.path).pinned[node.path] then
        return { text = " ", highlight = "NeoTreeDirectoryIcon" }
    end
    return { text = "" }
end

function M.setup(config)
    local defaults = require("neo-tree.defaults").renderers
    config.renderers = config.renderers or {}
    for _, kind in ipairs({ "file", "directory" }) do
        local renderer = vim.deepcopy(config.renderers[kind] or defaults[kind])
        table.insert(renderer, 2, { "pin" })
        for _, part in ipairs(renderer) do
            if part[1] == "container" then
                part.content = vim.tbl_filter(function(component)
                    return component[1] ~= "type" and component[1] ~= "created"
                end, part.content)
            end
        end
        config.renderers[kind] = renderer
    end
end

local function change(state, action)
    local node = state.tree:get_node()
    if not node or node.type == "message" then
        return
    end
    local root = state.path
    local parent = node:get_parent_id()
    local data = load(root)
    if action == "reset" then
        data.order[parent or root] = nil
    elseif not parent then
        return
    elseif action == "toggle" then
        data.pinned[node.path] = not data.pinned[node.path] or nil
    else
        local paths, index = {}, nil
        for _, sibling in ipairs(state.tree:get_nodes(parent)) do
            if sibling.path and data.pinned[sibling.path] == data.pinned[node.path] then
                table.insert(paths, sibling.path)
                if sibling.path == node.path then
                    index = #paths
                end
            end
        end
        if not index or not paths[index + action] then
            return
        end
        local target = index + action
        paths[index], paths[target] = paths[target], paths[index]
        local order = data.order[parent] or {}
        for i, path in ipairs(paths) do
            order[path] = i
        end
        data.order[parent] = order
    end
    vim.fn.mkdir(directory, "p")
    vim.fn.writefile({ vim.json.encode(data) }, filename(root))
    require("neo-tree.sources.filesystem").navigate(state, root, nil, function()
        require("neo-tree.ui.renderer").focus_node(state, node.id, true)
    end)
end

function M.toggle(state)
    change(state, "toggle")
end
function M.up(state)
    change(state, -1)
end
function M.down(state)
    change(state, 1)
end
function M.reset(state)
    change(state, "reset")
end

function M.pick(state)
    local root = state.path
    local paths = vim.tbl_keys(load(root).pinned)
    table.sort(paths)
    if #paths == 0 then
        return vim.notify("Нажмите gp на файле или папке в Neo-tree")
    end
    local command = require("neo-tree.command")
    local position = state.current_position
    if position == "float" then
        command.execute({ action = "close", source = "filesystem", position = position })
    end
    vim.ui.select(paths, {
        prompt = "Закреплённые файлы и папки",
        format_item = function(path)
            return vim.fs.relpath(root, path) or path
        end,
    }, function(path)
        if path and vim.fn.isdirectory(path) == 1 then
            command.execute({ source = "filesystem", position = position, dir = root, reveal_file = path })
        elseif path and vim.fn.filereadable(path) == 1 then
            vim.cmd.edit(vim.fn.fnameescape(path))
        elseif path then
            vim.notify("Путь недоступен: " .. path, vim.log.levels.WARN)
        end
    end)
end

return M
