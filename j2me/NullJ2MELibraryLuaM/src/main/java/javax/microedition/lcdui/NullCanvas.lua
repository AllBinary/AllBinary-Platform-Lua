-- Generated Code Do Not Modify
-- package javax.microedition.lcdui

local NullCanvas = {}
package.loaded["javax.microedition.lcdui.NullCanvas"] = NullCanvas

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

local Stack = java_lazy("java.util.Stack")
local Canvas = require("javax.microedition.lcdui.Canvas")
local Command = java_lazy("javax.microedition.lcdui.Command")
local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local Graphics = java_lazy("javax.microedition.lcdui.Graphics")

-- Java library Throwable. tostring gives the message like Java getMessage.
local function java_exception(className, message, cause)
    if cause == nil and type(message) == "table" then
        cause = message
        message = tostring(message)
    end
    local exception = {className = className, message = message, cause = cause}
    function exception:getMessage() return self.message end
    function exception:getCause() return self.cause end
    function exception:printStackTrace() print(debug.traceback(tostring(self))) end
    return setmetatable(exception, {__tostring = function(self) if self.message ~= nil then return tostring(self.message) end return self.className end})
end

-- Sub interfaces: the interface tables a class implements (java_interfaces) and the interfaces they extend
local function java_is_interface(interface, name, depth)
    interface = java_real(interface)
    if type(interface) ~= "table" or depth > 32 then return false end
    if rawget(interface, "className") == name then return true end
    local interfaces = rawget(interface, "java_interfaces")
    if interfaces ~= nil then
        for _, each in pairs(interfaces()) do if java_is_interface(each, name, depth + 1) then return true end end
    end
    local parent = getmetatable(interface)
    return parent ~= nil and parent.__index ~= interface and java_is_interface(parent.__index, name, depth + 1)
end

local function java_class_matches(class, name)
    while type(class) == "table" do
        class = java_real(class)
        if rawget(class, "className") == name then return true end
        local implements = rawget(class, "java_implements")
        if implements ~= nil and string.find(implements, " " .. name .. " ", 1, true) then return true end
        local interfaces = rawget(class, "java_interfaces")
        if interfaces ~= nil then
            for _, each in pairs(interfaces()) do if java_is_interface(each, name, 0) then return true end end
        end
        local parent = getmetatable(class)
        if parent ~= nil then class = parent.__index
        else
            local index = rawget(class, "__index")
            if index ~= class then class = index else class = nil end
        end
    end
    return false
end
local java_type_matches = setmetatable({}, {__mode = "k"})
local function java_is(object, name)
    if type(object) ~= "table" then return false end
    local class = getmetatable(object)
    if type(class) ~= "table" then return false end
    local matches = java_type_matches[class]
    if matches and matches[name] then return true end
    if not java_class_matches(class, name) then return false end
    if not matches then matches = {}; java_type_matches[class] = matches end
    matches[name] = true
    return true
end

local function java_super_init(base, self, ...)
    local proxy = getmetatable(base)
    if type(proxy) == "table" and rawget(proxy, "__jmodule") then base = require(proxy.__jmodule) end
    local init = rawget(base, "_jinit")
    if init ~= nil then return init(self, ...) end
    if base.new ~= nil then
        local object = base.new(...)
        if type(object) == "table" then
            for key, value in pairs(object) do if rawget(self, key) == nil then self[key] = value end end
        end
    end
end

local function java_overload(class, name, count, test, signature)
    local parent = getmetatable(class)
    local base = parent and parent.__index
    if type(base) ~= "table" or base == class then return end
    local override = rawget(class, name)
    local mangled = name .. "_j" .. count
    local signatureKey = mangled .. "__jsignature"
    -- an inherited overload with the same count and other parameter types (Control.drawBackground(hDC, rect, pixel, tx, ty)
    -- and Canvas.drawBackground(gc, x, y, width, height)) is called when the arguments do not match the override.
    -- The inherited method is found at the first call (the base class can still be loading at definition time) and kept:
    -- false when there is none or it has the same Java parameter types (an override, not an overload), then no type test
    local resolved = nil
    local function resolve()
        local inherited = base[mangled]
        if inherited == nil then local plain = base[name] if plain ~= nil and plain ~= base[name .. "__jdispatcher"] then inherited = plain end end
        if inherited == nil or inherited == override then return false end
        if signature ~= nil then
            local current = base
            while type(current) == "table" do
                if rawget(current, mangled) ~= nil then
                    if rawget(current, signatureKey) == signature then return false end
                    break
                end
                local up = getmetatable(current)
                up = up and up.__index
                if up == current then up = nil end
                current = up
            end
        end
        return inherited
    end
    local typed = function(self, ...)
        if resolved == nil then resolved = resolve() end
        if resolved == false or test == nil or test(...) then return override(self, ...) end
        return resolved(self, ...)
    end
    class[mangled] = typed
    if signature ~= nil then class[signatureKey] = signature end
    -- the inherited method is looked up at the call: the base class can still be loading (require cycle)
    local dispatcher = function(self, ...)
        if select("#", ...) == count then return typed(self, ...) end
        local inherited = base[name]
        if inherited == nil then return override(self, ...) end
        return inherited(self, ...)
    end
    class[name] = dispatcher
    class[name .. "__jdispatcher"] = dispatcher
end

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

-- class table NullCanvas is declared before the requires
NullCanvas.__index = NullCanvas
NullCanvas.className = "NullCanvas"
NullCanvas.javaClassName = "javax.microedition.lcdui.NullCanvas"
setmetatable(NullCanvas, {__index = Canvas})


function NullCanvas._jinit(self)
    java_super_init(Canvas, self)
    return self
end

function NullCanvas.new(...)
    local self = setmetatable({}, NullCanvas)
    NullCanvas._jinit(self, ...)
    return self
end


function NullCanvas:setFullScreenMode(mode)
end
java_overload(NullCanvas, "setFullScreenMode", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function NullCanvas:sizeChanged(w, h)
end
java_overload(NullCanvas, "sizeChanged", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function NullCanvas:getCommandStack()
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(NullCanvas, "getCommandStack", 0, nil, "")


function NullCanvas:isCommand(command)
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(NullCanvas, "isCommand", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Command")) end, "ClassOrInterfaceType:Command")


function NullCanvas:addCommand(command)
end
java_overload(NullCanvas, "addCommand", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Command")) end, "ClassOrInterfaceType:Command")


function NullCanvas:removeCommand(command)
end
java_overload(NullCanvas, "removeCommand", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Command")) end, "ClassOrInterfaceType:Command")


function NullCanvas:removeAllCommands()
end
java_overload(NullCanvas, "removeAllCommands", 0, nil, "")


function NullCanvas:setCommandListener(l)
end
java_overload(NullCanvas, "setCommandListener", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "CommandListener")) end, "ClassOrInterfaceType:CommandListener")


function NullCanvas:getCustomCommandListener()
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(NullCanvas, "getCustomCommandListener", 0, nil, "")


function NullCanvas:isPaused()
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(NullCanvas, "isPaused", 0, nil, "")


function NullCanvas:removePauseCommand()
end
java_overload(NullCanvas, "removePauseCommand", 0, nil, "")


function NullCanvas:pause()
end
java_overload(NullCanvas, "pause", 0, nil, "")


function NullCanvas:unPause()
end
java_overload(NullCanvas, "unPause", 0, nil, "")


-- throws Exception
function NullCanvas:process()
end
java_overload(NullCanvas, "process", 0, nil, "")


function NullCanvas:paint(graphics)
end
java_overload(NullCanvas, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")


function NullCanvas:destroy()
end
java_overload(NullCanvas, "destroy", 0, nil, "")


function NullCanvas:setPaused(isPaused)
        error(require("java.lang.RuntimeException").new(), 0)
end
java_overload(NullCanvas, "setPaused", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function NullCanvas:pointerDragged(x, y)
end
java_overload(NullCanvas, "pointerDragged", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function NullCanvas:pointerPressed(x, y)
end
java_overload(NullCanvas, "pointerPressed", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function NullCanvas:pointerReleased(x, y)
end
java_overload(NullCanvas, "pointerReleased", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")

NullCanvas.NULL_CANVAS = NullCanvas.new()

return NullCanvas

