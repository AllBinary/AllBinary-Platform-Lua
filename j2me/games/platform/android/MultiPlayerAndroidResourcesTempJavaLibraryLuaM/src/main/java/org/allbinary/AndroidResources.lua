-- Generated Code Do Not Modify
-- package org.allbinary

local AndroidResources = {}
package.loaded["org.allbinary.AndroidResources"] = AndroidResources

require("java.lang.String")
local function java_lazy(name)
    local module
    return setmetatable({}, {__jmodule = name,
        __index = function(_, key) module = module or require(name) return module[key] end,
        __newindex = function(_, key, value) module = module or require(name) module[key] = value end})
end
local function java_real(class)
    local metatable = type(class) == "table" and getmetatable(class)
    if metatable and rawget(metatable, "__jmodule") then return require(metatable.__jmodule) end
    return class
end

local R = java_lazy("org.allbinary.game.testgamedemo.R")

local function java_idiv(a, b)
    local q = a / b
    if q < 0 then return math.ceil(q) end
    return math.floor(q)
end

local function java_int(value)
    -- a char (1 character string) whose type the converter did not know: (byte) name.charAt(i)
    if type(value) == "string" then
        local ok, code = pcall(utf8.codepoint, value)
        if ok and code ~= nil then return code end
        return string.byte(value) or 0
    end
    if value < 0 then return math.tointeger(math.ceil(value)) end
    return math.tointeger(math.floor(value))
end

-- class table AndroidResources is declared before the requires
AndroidResources.__index = AndroidResources
AndroidResources.className = "AndroidResources"
AndroidResources.javaClassName = "org.allbinary.AndroidResources"

function AndroidResources:_init_fields()
    self.drawable = R.drawable.new()
    self.id = R.id.new()
    self.layout_f = R.layout.new()
    self.raw = R.raw.new()
    self.string_ = R.string.new()
end

function AndroidResources._jinit(self)
    AndroidResources._init_fields(self)
    return self
end

function AndroidResources.new()
    return AndroidResources._jinit(setmetatable({}, AndroidResources))
end


function AndroidResources.getInstance()
        return AndroidResources.instance_f
end

AndroidResources.instance_f = AndroidResources.new()

return AndroidResources

