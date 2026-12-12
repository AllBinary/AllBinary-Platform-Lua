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
-- package org.allbinary.graphics.canvas.transition.progress

local AndroidTitleProgressBar = {}
package.loaded["org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar"] = AndroidTitleProgressBar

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

local Graphics = java_lazy("javax.microedition.lcdui.Graphics")
local NullProgressActivity = java_lazy("org.allbinary.android.activity.NullProgressActivity")
local ProgressActivityInterface = java_lazy("org.allbinary.android.activity.ProgressActivityInterface")
local BasicColor = java_lazy("org.allbinary.graphics.color.BasicColor")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local CommonStrings = java_lazy("org.allbinary.string.CommonStrings")
local ProgressCanvas = require("org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")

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

local java_super_found = setmetatable({}, {__mode = "k"})
local function java_super(class, name, count)
    local byName = java_super_found[class]
    local byCount = byName and byName[name]
    local found = byCount and byCount[count]
    if found ~= nil then return found end
    local mangled = name .. "_j" .. count
    local current = class
    while type(current) == "table" do
        local method = rawget(current, mangled)
        if method == nil then
            method = rawget(current, name)
            if method ~= nil and method == rawget(current, name .. "__jdispatcher") then method = nil end
        end
        if method ~= nil then found = method break end
        local parent = getmetatable(current)
        local index = parent and parent.__index
        if index == current then index = nil end
        current = index
    end
    if found == nil then return class[name] end
    if byName == nil then byName = {} java_super_found[class] = byName end
    if byCount == nil then byCount = {} byName[name] = byCount end
    byCount[count] = found
    return found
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

-- class table AndroidTitleProgressBar is declared before the requires
AndroidTitleProgressBar.__index = AndroidTitleProgressBar
AndroidTitleProgressBar.className = "AndroidTitleProgressBar"
AndroidTitleProgressBar.javaClassName = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar"
setmetatable(AndroidTitleProgressBar, {__index = ProgressCanvas})
local TitleProgressBarSetProgressRunnable = {}
    TitleProgressBarSetProgressRunnable.__index = TitleProgressBarSetProgressRunnable
    TitleProgressBarSetProgressRunnable.className = "TitleProgressBarSetProgressRunnable"
    TitleProgressBarSetProgressRunnable.javaClassName = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarSetProgressRunnable"
    TitleProgressBarSetProgressRunnable.java_implements = " Runnable "
    TitleProgressBarSetProgressRunnable.java_interfaces = function() return {Runnable} end
    AndroidTitleProgressBar.TitleProgressBarSetProgressRunnable = TitleProgressBarSetProgressRunnable

    function TitleProgressBarSetProgressRunnable:_init_fields()
        if self.androidTitleProgressBar == nil then self.androidTitleProgressBar = nil end
    end
    

    function TitleProgressBarSetProgressRunnable._jinit(self, androidTitleProgressBar)
        TitleProgressBarSetProgressRunnable._init_fields(self)
            self.androidTitleProgressBar = androidTitleProgressBar
        return self
    end

    function TitleProgressBarSetProgressRunnable.new(...)
        local self = setmetatable({}, TitleProgressBarSetProgressRunnable)
        TitleProgressBarSetProgressRunnable._jinit(self, ...)
        return self
    end
        function TitleProgressBarSetProgressRunnable.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, TitleProgressBarSetProgressRunnable)
            TitleProgressBarSetProgressRunnable._jinit(self, ...)
            return self
        end
    

    function TitleProgressBarSetProgressRunnable:run()
            local logUtil = LogUtil.getInstance()
            local commonStrings = CommonStrings.getInstance()
            local try_ok, try_error, try_value = pcall(function()
                local value = java_int(self.androidTitleProgressBar:getValue())
                self.androidTitleProgressBar.progressActivity:onTitleProgressBarSetProgress(value)
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                logUtil:put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            end
    end

local TitleProgressBarPortionSetProgressRunnable = {}
    TitleProgressBarPortionSetProgressRunnable.__index = TitleProgressBarPortionSetProgressRunnable
    TitleProgressBarPortionSetProgressRunnable.className = "TitleProgressBarPortionSetProgressRunnable"
    TitleProgressBarPortionSetProgressRunnable.javaClassName = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarPortionSetProgressRunnable"
    TitleProgressBarPortionSetProgressRunnable.java_implements = " Runnable "
    TitleProgressBarPortionSetProgressRunnable.java_interfaces = function() return {Runnable} end
    AndroidTitleProgressBar.TitleProgressBarPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable

    function TitleProgressBarPortionSetProgressRunnable:_init_fields()
        if self.androidTitleProgressBar == nil then self.androidTitleProgressBar = nil end
    end
    

    function TitleProgressBarPortionSetProgressRunnable._jinit(self, androidTitleProgressBar)
        TitleProgressBarPortionSetProgressRunnable._init_fields(self)
            self.androidTitleProgressBar = androidTitleProgressBar
        return self
    end

    function TitleProgressBarPortionSetProgressRunnable.new(...)
        local self = setmetatable({}, TitleProgressBarPortionSetProgressRunnable)
        TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
        return self
    end
        function TitleProgressBarPortionSetProgressRunnable.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, TitleProgressBarPortionSetProgressRunnable)
            TitleProgressBarPortionSetProgressRunnable._jinit(self, ...)
            return self
        end
    

    function TitleProgressBarPortionSetProgressRunnable:run()
            local logUtil = LogUtil.getInstance()
            local commonStrings = CommonStrings.getInstance()
            local try_ok, try_error, try_value = pcall(function()
                local value = java_int((self.androidTitleProgressBar:getValue() + self.androidTitleProgressBar:getMaxValue() / self.androidTitleProgressBar.portion))
                self.androidTitleProgressBar.progressActivity:onTitleProgressBarSetProgress(value)
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                logUtil:put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            end
    end

local ShowTitleProgressBarRunnable = {}
    ShowTitleProgressBarRunnable.__index = ShowTitleProgressBarRunnable
    ShowTitleProgressBarRunnable.className = "ShowTitleProgressBarRunnable"
    ShowTitleProgressBarRunnable.javaClassName = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$ShowTitleProgressBarRunnable"
    ShowTitleProgressBarRunnable.java_implements = " Runnable "
    ShowTitleProgressBarRunnable.java_interfaces = function() return {Runnable} end
    AndroidTitleProgressBar.ShowTitleProgressBarRunnable = ShowTitleProgressBarRunnable

    function ShowTitleProgressBarRunnable:_init_fields()
        if self.androidTitleProgressBar == nil then self.androidTitleProgressBar = nil end
    end
    

    function ShowTitleProgressBarRunnable._jinit(self, androidTitleProgressBar)
        ShowTitleProgressBarRunnable._init_fields(self)
            self.androidTitleProgressBar = androidTitleProgressBar
        return self
    end

    function ShowTitleProgressBarRunnable.new(...)
        local self = setmetatable({}, ShowTitleProgressBarRunnable)
        ShowTitleProgressBarRunnable._jinit(self, ...)
        return self
    end
        function ShowTitleProgressBarRunnable.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, ShowTitleProgressBarRunnable)
            ShowTitleProgressBarRunnable._jinit(self, ...)
            return self
        end
    

    function ShowTitleProgressBarRunnable:run()
            local logUtil = LogUtil.getInstance()
            local commonStrings = CommonStrings.getInstance()
            local try_ok, try_error, try_value = pcall(function()
                local maxValue = java_int(self.androidTitleProgressBar:getMaxValue())
                self.androidTitleProgressBar.progressActivity:onShowTitleProgressBar(maxValue, false)
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                logUtil:put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            end
    end

local DismissTitleProgressBarRunnable = {}
    DismissTitleProgressBarRunnable.__index = DismissTitleProgressBarRunnable
    DismissTitleProgressBarRunnable.className = "DismissTitleProgressBarRunnable"
    DismissTitleProgressBarRunnable.javaClassName = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$DismissTitleProgressBarRunnable"
    DismissTitleProgressBarRunnable.java_implements = " Runnable "
    DismissTitleProgressBarRunnable.java_interfaces = function() return {Runnable} end
    AndroidTitleProgressBar.DismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable

    function DismissTitleProgressBarRunnable:_init_fields()
        if self.androidTitleProgressBar == nil then self.androidTitleProgressBar = nil end
    end
    

    function DismissTitleProgressBarRunnable._jinit(self, androidTitleProgressBar)
        DismissTitleProgressBarRunnable._init_fields(self)
            self.androidTitleProgressBar = androidTitleProgressBar
        return self
    end

    function DismissTitleProgressBarRunnable.new(...)
        local self = setmetatable({}, DismissTitleProgressBarRunnable)
        DismissTitleProgressBarRunnable._jinit(self, ...)
        return self
    end
        function DismissTitleProgressBarRunnable.newEnclosed(outer, ...)
            local self = setmetatable({__javaOuter = outer}, DismissTitleProgressBarRunnable)
            DismissTitleProgressBarRunnable._jinit(self, ...)
            return self
        end
    

    function DismissTitleProgressBarRunnable:run()
            local logUtil = LogUtil.getInstance()
            local commonStrings = CommonStrings.getInstance()
            local try_ok, try_error, try_value = pcall(function()
                self.androidTitleProgressBar.progressActivity:onDismissTitleProgressBar()
            end)
            if not try_ok then
                local e = try_error
                if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                logUtil:put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            end
    end


function AndroidTitleProgressBar:_init_fields()
    self.showTitleProgressBarRunnable = ShowTitleProgressBarRunnable.newEnclosed(self, self)
    self.dismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable.newEnclosed(self, self)
    self.progressDialogPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable.newEnclosed(self, self)
    self.progressDialogSetProgressRunnable = TitleProgressBarSetProgressRunnable.newEnclosed(self, self)
    self.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITY
    self.portion = 0
end


function AndroidTitleProgressBar._jinit(self, title, backgroundBasicColor, foregroundBasicColor)
    java_super_init(ProgressCanvas, self, title, backgroundBasicColor, foregroundBasicColor)
    AndroidTitleProgressBar._init_fields(self)
        -- super(...) made self above
    return self
end

function AndroidTitleProgressBar.new(...)
    local self = setmetatable({}, AndroidTitleProgressBar)
    AndroidTitleProgressBar._jinit(self, ...)
    return self
end


function AndroidTitleProgressBar:init(activity)
        self.progressActivity = activity
end
java_overload(AndroidTitleProgressBar, "init", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "ProgressActivityInterface")) end, "ClassOrInterfaceType:ProgressActivityInterface")


function AndroidTitleProgressBar:isInitialized()
        if not rawequal(self.progressActivity, NullProgressActivity.NULL_PROGRESS_ACTIVITY) then
            return true
        else
            return false
        end
end
java_overload(AndroidTitleProgressBar, "isInitialized", 0, nil, "")


function AndroidTitleProgressBar:start()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
            java_super(ProgressCanvas, "start", 0)(self)
            self.progressActivity:runOnUiThread(self.showTitleProgressBarRunnable)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
        end
end
java_overload(AndroidTitleProgressBar, "start", 0, nil, "")


function AndroidTitleProgressBar:end_()
        local try_ok, try_error, try_value = pcall(function()
            self.logUtil:putF(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
            self.progressActivity:runOnUiThread(self.dismissTitleProgressBarRunnable)
            java_super(ProgressCanvas, "end_", 0)(self)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
        end
end
java_overload(AndroidTitleProgressBar, "end_", 0, nil, "")


function AndroidTitleProgressBar:addPortion(value, text, index)
        local try_ok, try_error, try_value = pcall(function()
            java_super(ProgressCanvas, "addPortion", 3)(self, value, text, index)
            self.portion = value
            self.progressActivity:runOnUiThread(self.progressDialogPortionSetProgressRunnable)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        end
end
java_overload(AndroidTitleProgressBar, "addPortion", 3, function(java_a1, java_a2, java_a3) return true and type(java_a1) == "number" and (java_a2 == nil or type(java_a2) == "string") and type(java_a3) == "number" end, "INT:,ClassOrInterfaceType:String,INT:")


function AndroidTitleProgressBar:addNormalPortion(value, text)
        local try_ok, try_error, try_value = pcall(function()
            java_super(ProgressCanvas, "addNormalPortion", 2)(self, value, text)
            self.portion = value
            self.progressActivity:runOnUiThread(self.progressDialogPortionSetProgressRunnable)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        end
end
java_overload(AndroidTitleProgressBar, "addNormalPortion", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and (java_a2 == nil or type(java_a2) == "string") end, "INT:,ClassOrInterfaceType:String")


function AndroidTitleProgressBar:setValue(value)
        local try_ok, try_error, try_value = pcall(function()
            java_super(ProgressCanvas, "setValue", 1)(self, value)
            self.progressActivity:runOnUiThread(self.progressDialogSetProgressRunnable)
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, "setValue", e)
        end
end
java_overload(AndroidTitleProgressBar, "setValue", 1, function(java_a1) return true and type(java_a1) == "number" end, "INT:")


function AndroidTitleProgressBar:waitUntilDisplayed()
end
java_overload(AndroidTitleProgressBar, "waitUntilDisplayed", 0, nil, "")


function AndroidTitleProgressBar:paint(graphics)
end
java_overload(AndroidTitleProgressBar, "paint", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "Graphics")) end, "ClassOrInterfaceType:Graphics")

return AndroidTitleProgressBar

