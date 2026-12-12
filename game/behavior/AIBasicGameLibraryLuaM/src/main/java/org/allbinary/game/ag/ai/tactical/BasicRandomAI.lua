--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.game.ag.ai.tactical

local BasicRandomAI = {}
package.loaded["org.allbinary.game.ag.ai.tactical.BasicRandomAI"] = BasicRandomAI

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

local Canvas = java_lazy("javax.microedition.lcdui.Canvas")
local BasicAI = require("org.allbinary.game.ai.BasicAI")
local InputProbability = java_lazy("org.allbinary.game.ag.ai.InputProbability")
local GameInput = java_lazy("org.allbinary.game.input.GameInput")
local MyRandomFactory = java_lazy("org.allbinary.game.rand.MyRandomFactory")
local AllBinaryLayer = java_lazy("org.allbinary.layer.AllBinaryLayer")
local AllBinaryLayerManager = java_lazy("org.allbinary.layer.AllBinaryLayerManager")
local Visitor = java_lazy("org.allbinary.logic.util.visitor.Visitor")
local GameTickTimeDelayHelperFactory = java_lazy("org.allbinary.time.GameTickTimeDelayHelperFactory")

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

-- class table BasicRandomAI is declared before the requires
BasicRandomAI.__index = BasicRandomAI
BasicRandomAI.className = "BasicRandomAI"
BasicRandomAI.javaClassName = "org.allbinary.game.ag.ai.tactical.BasicRandomAI"
setmetatable(BasicRandomAI, {__index = BasicAI})

function BasicRandomAI:_init_fields()
    self.i_random = 0
    if self.inputProbability == nil then self.inputProbability = nil end
    if self.visitor == nil then self.visitor = nil end
    self.keyArray = {jt = "I", Canvas.UP, Canvas.DOWN, Canvas.LEFT, Canvas.RIGHT, Canvas.KEY_NUM1, Canvas.KEY_NUM7, Canvas.KEY_NUM9}
    self.myRandomFactory = MyRandomFactory.getInstance()
end


function BasicRandomAI._jinit(self, ownerLayerInterface, gameInput, inputProbability, visitor)
    java_super_init(BasicAI, self, ownerLayerInterface, gameInput)
    BasicRandomAI._init_fields(self)
        -- super(...) made self above
        self.inputProbability = inputProbability
        self.visitor = visitor
    return self
end

function BasicRandomAI.new(...)
    local self = setmetatable({}, BasicRandomAI)
    BasicRandomAI._jinit(self, ...)
    return self
end


-- throws Exception
function BasicRandomAI:processAI(allBinaryLayerManager)
        if self.inputProbability:getTimeDelayHelper():isTime(GameTickTimeDelayHelperFactory.getInstance().startTime) then
            self.i_random = self.myRandomFactory:getAbsoluteNextInt(self.inputProbability:getMax())
            local repeat_ = false
            local repeatLikelyhoodIntegerArray = self.inputProbability:getRepeatLikelyhoodIntegerArray()
            if not rawequal(self:getLastKey(), -1) and require("allbinary_java").number_value(repeatLikelyhoodIntegerArray[self:getLastKey() + 1], "intValue") >= self.i_random then
                repeat_ = true
            end
            if not (repeat_) then
                local likelyhoodIntegerArray = self.inputProbability:getLikelyhoodIntegerArray()
                self.i_random = self.myRandomFactory:getAbsoluteNextInt(self.inputProbability:getMax())
                local size = (self.keyArray.n or #self.keyArray)
                local likelyhoodIntegerKeyArray = nil
                for index = 0, size - 1 do
                    local key = self.keyArray[index + 1]
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[key + 1]
                    if (likelyhoodIntegerArray.n or #likelyhoodIntegerArray) >= key and not rawequal(likelyhoodIntegerKeyArray[1], nil) then
                        if self.i_random >= require("allbinary_java").number_value(likelyhoodIntegerKeyArray[1], "intValue") and self.i_random < require("allbinary_java").number_value(likelyhoodIntegerKeyArray[2], "intValue") then
                            self:setLastKey(key)
                            break
                        end
                    end
                end
            end
            self.visitor:visit(self)
        end
end
java_overload(BasicRandomAI, "processAI", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AllBinaryLayerManager")) end, "ClassOrInterfaceType:AllBinaryLayerManager")

return BasicRandomAI

