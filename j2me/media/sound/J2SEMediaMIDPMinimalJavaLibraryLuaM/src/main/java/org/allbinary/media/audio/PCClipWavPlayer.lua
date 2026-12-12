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
-- package org.allbinary.media.audio

local PCClipWavPlayer = {}
package.loaded["org.allbinary.media.audio.PCClipWavPlayer"] = PCClipWavPlayer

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

local ARunnable = java_lazy("org.allbinary.thread.ARunnable")
local ByteArrayInputStream = java_lazy("java.io.ByteArrayInputStream")
local InputStream = java_lazy("java.io.InputStream")
local Control = java_lazy("javax.microedition.media.Control")
local MediaException = java_lazy("javax.microedition.media.MediaException")
local PlayerListener = java_lazy("javax.microedition.media.PlayerListener")
local AudioInputStream = java_lazy("javax.sound.sampled.AudioInputStream")
local AudioSystem = java_lazy("javax.sound.sampled.AudioSystem")
local Clip = java_lazy("javax.sound.sampled.Clip")
local FloatControl = java_lazy("javax.sound.sampled.FloatControl")
local LineEvent = java_lazy("javax.sound.sampled.LineEvent")
local LineListener = java_lazy("javax.sound.sampled.LineListener")
local NullUtil = java_lazy("org.allbinary.logic.NullUtil")
local LogUtil = java_lazy("org.allbinary.logic.communication.log.LogUtil")
local PreLogUtil = java_lazy("org.allbinary.logic.communication.log.PreLogUtil")
local StringUtil = java_lazy("org.allbinary.logic.string.StringUtil")
local MusicThreadPool = java_lazy("org.allbinary.thread.MusicThreadPool")
local BasicPlayer = require("org.allbinary.media.audio.BasicPlayer")
local NullAudioFormat = java_lazy("org.allbinary.media.audio.NullAudioFormat")
local NullClip = java_lazy("org.allbinary.media.audio.NullClip")
local NullControl = java_lazy("org.allbinary.media.audio.NullControl")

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

local function java_new_array(default, size, ...)
    local array = {n = size}
    if select("#", ...) > 0 then
        for index = 1, size do array[index] = java_new_array(default, ...) end
    else
        for index = 1, size do array[index] = default end
    end
    return array
end

-- JNI element code (I, J, S, B, F, D) of a primitive array for the overload type dispatch
local function java_typed_array(code, array)
    array.jt = code
    return array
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

-- class table PCClipWavPlayer is declared before the requires
PCClipWavPlayer.__index = PCClipWavPlayer
PCClipWavPlayer.className = "PCClipWavPlayer"
PCClipWavPlayer.javaClassName = "org.allbinary.media.audio.PCClipWavPlayer"
setmetatable(PCClipWavPlayer, {__index = BasicPlayer})
PCClipWavPlayer.java_implements = " LineListener "
PCClipWavPlayer.java_interfaces = function() return {LineListener} end

function PCClipWavPlayer:_init_fields()
    self.logUtil = LogUtil.getInstance()
    if self.audioInputStream == nil then self.audioInputStream = nil end
    if self.clip == nil then self.clip = nil end
end


function PCClipWavPlayer._jinit(self, inputStream)
    java_super_init(BasicPlayer, self)
    PCClipWavPlayer._init_fields(self)
        local audioInputStream = AudioInputStream.new(ByteArrayInputStream.new(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0)
        local clip = NullClip.new()
        local try_ok, try_error, try_value = pcall(function()
            audioInputStream = AudioSystem.getAudioInputStream(inputStream)
            clip = self:create(audioInputStream)
            if rawequal(clip, nil) then
                self.logUtil:put("Clip was null", self, self.commonStrings.CONSTRUCTOR, require("java.lang.Exception").new())
                error(require("java.lang.RuntimeException").new(), 0)
            end
        end)
        if not try_ok then
            local e = try_error
            if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
            self.logUtil:put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        end
        self.audioInputStream = audioInputStream
        self.clip = clip
    return self
end

function PCClipWavPlayer.new(...)
    local self = setmetatable({}, PCClipWavPlayer)
    PCClipWavPlayer._jinit(self, ...)
    return self
end


function PCClipWavPlayer:close()
        MusicThreadPool.getInstance():runTask((function()
            local java_outer_self = self
        local o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index = ARunnable})
            

            function o:run()
                local try_ok, try_error, try_value = pcall(function()
                    ;(self.close2 and self or java_outer_self):close2()
            
                end)
                if not try_ok then
                    local e = try_error
                    if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
                end
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(PCClipWavPlayer, "close", 0, nil, "")


-- throws Exception
function PCClipWavPlayer:close2()
        self.clip:drain()
        self.clip:flush()
        self.clip:close()
end
java_overload(PCClipWavPlayer, "close2", 0, nil, "")


function PCClipWavPlayer:getContentType()
        return StringUtil.getInstance().EMPTY_STRING
end
java_overload(PCClipWavPlayer, "getContentType", 0, nil, "")


-- throws MediaException
function PCClipWavPlayer:start()
        MusicThreadPool.getInstance():runTask((function()
            local java_outer_self = self
        local o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index = ARunnable})
            

            function o:run()
                local try_ok, try_error, try_value = pcall(function()
                    ;(self.start2 and self or java_outer_self):start2()
            
                end)
                if not try_ok then
                    local e = try_error
                    if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
                end
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(PCClipWavPlayer, "start", 0, nil, "")


-- throws Exception
function PCClipWavPlayer:start2()
        self.clip:setFramePosition(0)
        self.clip:loop(self:getLoopCount())
        self.clip:start()
        java_super(BasicPlayer, "start", 0)(self)
end
java_overload(PCClipWavPlayer, "start2", 0, nil, "")


-- throws Exception
function PCClipWavPlayer:create(audioInputStream)
        local clip = AudioSystem.getClip()
        clip:addLineListener(self)
        clip:open(audioInputStream)
        return clip
end
java_overload(PCClipWavPlayer, "create", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "AudioInputStream")) end, "ClassOrInterfaceType:AudioInputStream")


-- throws MediaException
function PCClipWavPlayer:stop()
        MusicThreadPool.getInstance():runTask((function()
            local java_outer_self = self
        local o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index = ARunnable})
            

            function o:run()
                local try_ok, try_error, try_value = pcall(function()
                    ;(self.stop2 and self or java_outer_self):stop2()
            
                end)
                if not try_ok then
                    local e = try_error
                    if type(e) ~= "table" then e = require("java.lang.RuntimeException").new(tostring(e)) end
                    PreLogUtil.putOE(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
                end
            end
            java_overload(o, "run", 0, nil, "")
            return o
        end)())
end
java_overload(PCClipWavPlayer, "stop", 0, nil, "")


-- throws Exception
function PCClipWavPlayer:stop2()
        self.clip:stop()
        java_super(BasicPlayer, "stop", 0)(self)
end
java_overload(PCClipWavPlayer, "stop2", 0, nil, "")


function PCClipWavPlayer:getControl(controlType)
        return NullControl.new()
end
java_overload(PCClipWavPlayer, "getControl", 1, function(java_a1) return true and (java_a1 == nil or type(java_a1) == "string") end, "ClassOrInterfaceType:String")


function PCClipWavPlayer:getControls()
        return java_new_array(nil, 0)
end
java_overload(PCClipWavPlayer, "getControls", 0, nil, "")


function PCClipWavPlayer:setVolume(leftVolume, rightVolume)
        self:setVolumeF(((leftVolume + 0.0)) / 100.0)
end
java_overload(PCClipWavPlayer, "setVolume", 2, function(java_a1, java_a2) return true and type(java_a1) == "number" and type(java_a2) == "number" end, "INT:,INT:")


function PCClipWavPlayer:getVolume()
        local masterGainFloatControl = self.clip:getControl(FloatControl.Type.MASTER_GAIN)
        return (((10.0) ^ (masterGainFloatControl:getValue() / 20.0)) + 0.0)
end
java_overload(PCClipWavPlayer, "getVolume", 0, nil, "")


function PCClipWavPlayer:setVolumeF(volume)
        if volume < 0.0 or volume > 1.0 then
            error(require("java.lang.IllegalArgumentException").new(require("allbinary_java").to_string("Volume: ") .. require("allbinary_java").to_string(volume)), 0)
        end
        local masterGainFloatControl = self.clip:getControl(FloatControl.Type.MASTER_GAIN)
        masterGainFloatControl:setValue(20.0 * (require("java.lang.Math").log10(volume) + 0.0))
end
java_overload(PCClipWavPlayer, "setVolumeF", 1, function(java_a1) return true and type(java_a1) == "number" end, "FLOAT:")


function PCClipWavPlayer:getDuration()
        return self.clip:getMicrosecondLength() / 1000
end
java_overload(PCClipWavPlayer, "getDuration", 0, nil, "")


function PCClipWavPlayer:update(event)
        if require("allbinary_java").equals(event:getType(), LineEvent.Type.STOP) then
            local size = self.listenersList:size()
            for index = 0, size - 1 do
                local listener = self.listenersList:get(size)
                listener:playerUpdate(self, PlayerListener.END_OF_MEDIA, nil)
            end
        end
end
java_overload(PCClipWavPlayer, "update", 1, function(java_a1) return true and (java_a1 == nil or java_is(java_a1, "LineEvent")) end, "ClassOrInterfaceType:LineEvent")

return PCClipWavPlayer

