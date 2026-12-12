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
-- package org.allbinary.midlet

local AllBinaryMidlet = {}
package.loaded["org.allbinary.midlet.AllBinaryMidlet"] = AllBinaryMidlet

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

local Command = java_lazy("javax.microedition.lcdui.Command")
local CommandListener = java_lazy("javax.microedition.lcdui.CommandListener")
local Display = java_lazy("javax.microedition.lcdui.Display")
local Displayable = java_lazy("javax.microedition.lcdui.Displayable")
local NullCanvas = java_lazy("javax.microedition.lcdui.NullCanvas")
local MIDlet = require("javax.microedition.midlet.MIDlet")
local MIDletStateChangeException = java_lazy("javax.microedition.midlet.MIDletStateChangeException")
local StdUtil = java_lazy("org.allbinary.logic.StdUtil")
local ForcedLogUtil = java_lazy("org.allbinary.logic.communication.log.ForcedLogUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local StringMaker = java_lazy("org.allbinary.logic.string.StringMaker")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local EventStrings = java_lazy("org.allbinary.logic.util.event.EventStrings")
local CommonLabels = java_lazy("org.allbinary.string.CommonLabels")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local Memory = java_lazy("org.allbinary.system.Memory")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local ABHashtable = java_lazy("org.allbinary.util.ABHashtable")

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

-- class table AllBinaryMidlet is declared before the requires
AllBinaryMidlet.__index = AllBinaryMidlet
AllBinaryMidlet.className = "AllBinaryMidlet"
AllBinaryMidlet.javaClassName = "org.allbinary.midlet.AllBinaryMidlet"
setmetatable(AllBinaryMidlet, {__index = MIDlet})
AllBinaryMidlet.java_implements = " CommandListener "
AllBinaryMidlet.java_interfaces = function() return {CommandListener} end

function AllBinaryMidlet:_init_fields()
    self.logUtil = LogUtil.getInstance()
    self.commonStrings = CommonStrings.getInstance()
    self.SET_DISPLAY = "setDisplay"
    self.SETTING_ = "Setting: "
    self._DISPLAY_ = " Display: "
    self.SETTING_NO_TITLE = "Setting: No Title, Display: "
    self.hashtable = StdUtil.getInstance():createHashtable()
    if self.midletDestroyed == nil then self.midletDestroyed = false end
end


function AllBinaryMidlet.getNullInstance()
        if rawequal(AllBinaryMidlet.NULL_ALLBINARY_MIDLET, NullUtil.getInstance().NULL_OBJECT) then
            AllBinaryMidlet.NULL_ALLBINARY_MIDLET = AllBinaryMidlet.new()
        end
        return AllBinaryMidlet.NULL_ALLBINARY_MIDLET
end


function AllBinaryMidlet._jinit(self)
    java_super_init(MIDlet, self)
    AllBinaryMidlet._init_fields(self)
        self.logUtil:putF(self.commonStrings.CONSTRUCTOR, self, "AllBinaryMidlet::AllBinaryMidlet")
    return self
end

function AllBinaryMidlet.new(...)
    local self = setmetatable({}, AllBinaryMidlet)
    AllBinaryMidlet._jinit(self, ...)
    return self
end


function AllBinaryMidlet:setDisplay(newDisplay)
        local title = StringUtil.getInstance().EMPTY_STRING
        if not rawequal(newDisplay, NullCanvas.NULL_CANVAS) then
            title = newDisplay:getTitle()
            self.logUtil:putF(tostring(StringMaker.new():append(self.SETTING_):append(title):append(self._DISPLAY_):append(StringUtil.getInstance():toString(newDisplay))), self, self.SET_DISPLAY)
        end
        local display = self:getDisplay()
        display:setCurrent(newDisplay)
end
java_overload(AllBinaryMidlet, "setDisplay", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Displayable")) end, "ClassOrInterfaceType:Displayable")


function AllBinaryMidlet:getDisplay()
        return Display.getDisplay(self)
end
java_overload(AllBinaryMidlet, "getDisplay", 0, nil, "")


function AllBinaryMidlet:getCurrentDisplayable()
        return Display.getDisplay(self):getCurrent()
end
java_overload(AllBinaryMidlet, "getCurrentDisplayable", 0, nil, "")


function AllBinaryMidlet:setDestroyed(destroyed)
        self.midletDestroyed = destroyed
end
java_overload(AllBinaryMidlet, "setDestroyed", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


function AllBinaryMidlet:isDestroyed()
        return self.midletDestroyed
end
java_overload(AllBinaryMidlet, "isDestroyed", 0, nil, "")


-- throws MIDletStateChangeException
function AllBinaryMidlet:startApp()
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
end
java_overload(AllBinaryMidlet, "startApp", 0, nil, "")


function AllBinaryMidlet:pauseApp()
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
end
java_overload(AllBinaryMidlet, "pauseApp", 0, nil, "")


function AllBinaryMidlet:destroyAppInRunnable(unconditional, isProgress)
end
java_overload(AllBinaryMidlet, "destroyAppInRunnable", 2, function(java_a1, java_a2) return true and type(java_a1) == "boolean" and type(java_a2) == "boolean" end, "BOOLEAN:,BOOLEAN:")


function AllBinaryMidlet:destroyApp(unconditional)
        local METHOD_NAME = "AllBinaryMidlet::destroyApp"
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, METHOD_NAME)
            PreLogUtil.put(Memory.getInfo(), self, METHOD_NAME)
            self:setDestroyed(true)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, METHOD_NAME, e)
        end
end
java_overload(AllBinaryMidlet, "destroyApp", 1, function(java_a1) return true and type(java_a1) == "boolean" end, "BOOLEAN:")


-- throws Exception
function AllBinaryMidlet:setStartStateHashtable(hashtable)
        self.logUtil:putF(tostring(StringMaker.new():append(CommonLabels.getInstance().START_LABEL):append(StringUtil.getInstance():toString(hashtable))), self, "setStartStateHashtable")
        self.hashtable = hashtable
end
java_overload(AllBinaryMidlet, "setStartStateHashtable", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ABHashtable")) end, "ClassOrInterfaceType:ABHashtable")


-- throws Exception
function AllBinaryMidlet:getStartStateHashtable()
        self.logUtil:putF(tostring(StringMaker.new():append(CommonLabels.getInstance().START_LABEL):append(StringUtil.getInstance():toString(self.hashtable))), self, "getStartStateHashtable")
        return self.hashtable
end
java_overload(AllBinaryMidlet, "getStartStateHashtable", 0, nil, "")


-- throws Exception
function AllBinaryMidlet:getCurrentStateHashtable()
        self.logUtil:putF(self.commonStrings.START, self, "getStateHashtable")
        return StdUtil.getInstance().NULL_TABLE
end
java_overload(AllBinaryMidlet, "getCurrentStateHashtable", 0, nil, "")


function AllBinaryMidlet:commandAction(command, displayable)
end
java_overload(AllBinaryMidlet, "commandAction", 2, function(java_a1, java_a2) return true and (java_a1 == nil or java_is(java_a1, "Command")) and (java_a2 == nil or java_is(java_a2, "Displayable")) end, "ClassOrInterfaceType:Command,ClassOrInterfaceType:Displayable")

AllBinaryMidlet.NULL_ALLBINARY_MIDLET = NullUtil.getInstance().NULL_OBJECT

return AllBinaryMidlet

