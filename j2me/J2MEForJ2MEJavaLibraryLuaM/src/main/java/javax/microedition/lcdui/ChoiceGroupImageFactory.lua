-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package javax.microedition.lcdui

local ChoiceGroupImageFactory = {}
package.loaded["javax.microedition.lcdui.ChoiceGroupImageFactory"] = ChoiceGroupImageFactory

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

local MIDPUtil = java_lazy("org.allbinary.MIDPUtil")
local Image = java_lazy("javax.microedition.lcdui.Image")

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

-- class table ChoiceGroupImageFactory is declared before the requires
ChoiceGroupImageFactory.__index = ChoiceGroupImageFactory
ChoiceGroupImageFactory.className = "ChoiceGroupImageFactory"
ChoiceGroupImageFactory.javaClassName = "javax.microedition.lcdui.ChoiceGroupImageFactory"

function ChoiceGroupImageFactory:_init_fields()
    self.multiOff = {jt = "B", ((java_int(-119) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ((java_int(-12) + 0x80 & 0xFF) - 0x80), ((java_int(-117) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 6, 80, 76, 84, 69, ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-57) + 0x80 & 0xFF) - 0x80), 75, ((java_int(-33) + 0x80 & 0xFF) - 0x80), ((java_int(-8) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 30, 73, 68, 65, 84, 120, ((java_int(-38) + 0x80 & 0xFF) - 0x80), 99, 96, 96, 96, 96, 12, 101, ((java_int(-8) + 0x80 & 0xFF) - 0x80), ((java_int(-51) + 0x80 & 0xFF) - 0x80), ((java_int(-32) + 0x80 & 0xFF) - 0x80), ((java_int(-64) + 0x80 & 0xFF) - 0x80), 32, ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-60) + 0x80 & 0xFF) - 0x80), ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-128) + 0x80 & 0xFF) - 0x80), 11, 51, ((java_int(-122) + 0x80 & 0xFF) - 0x80), 50, ((java_int(-4) + 0x80 & 0xFF) - 0x80), 6, 0, 63, 116, 3, 1, 53, ((java_int(-108) + 0x80 & 0xFF) - 0x80), 39, ((java_int(-26) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 0, 73, 69, 78, 68, ((java_int(-82) + 0x80 & 0xFF) - 0x80), 66, 96, ((java_int(-126) + 0x80 & 0xFF) - 0x80)}
    self.multiOn = {jt = "B", ((java_int(-119) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, ((java_int(-12) + 0x80 & 0xFF) - 0x80), ((java_int(-117) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, ((java_int(-103) + 0x80 & 0xFF) - 0x80), 14, ((java_int(-47) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 53, 73, 68, 65, 84, 120, ((java_int(-38) + 0x80 & 0xFF) - 0x80), 99, 96, 96, 124, ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-16) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-77) + 0x80 & 0xFF) - 0x80), 3, ((java_int(-45) + 0x80 & 0xFF) - 0x80), 65, ((java_int(-111) + 0x80 & 0xFF) - 0x80), 15, 76, 12, 108, 12, 76, 12, ((java_int(-4) + 0x80 & 0xFF) - 0x80), 12, 76, 12, 18, 12, 76, ((java_int(-68) + 0x80 & 0xFF) - 0x80), 127, 24, ((java_int(-104) + 0x80 & 0xFF) - 0x80), 126, 45, 96, 96, ((java_int(-7) + 0x80 & 0xFF) - 0x80), ((java_int(-11) + 0x80 & 0xFF) - 0x80), ((java_int(-109) + 0x80 & 0xFF) - 0x80), ((java_int(-127) + 0x80 & 0xFF) - 0x80), ((java_int(-23) + 0x80 & 0xFF) - 0x80), ((java_int(-65) + 0x80 & 0xFF) - 0x80), 3, 3, ((java_int(-29) + 0x80 & 0xFF) - 0x80), 127, ((java_int(-122) + 0x80 & 0xFF) - 0x80), ((java_int(-113) + 0x80 & 0xFF) - 0x80), 0, 5, 37, 12, ((java_int(-34) + 0x80 & 0xFF) - 0x80), 1, ((java_int(-99) + 0x80 & 0xFF) - 0x80), ((java_int(-83) + 0x80 & 0xFF) - 0x80), 100, 0, 0, 0, 0, 73, 69, 78, 68, ((java_int(-82) + 0x80 & 0xFF) - 0x80), 66, 96, ((java_int(-126) + 0x80 & 0xFF) - 0x80)}
    self.radioOff = {jt = "B", ((java_int(-119) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ((java_int(-44) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-97) + 0x80 & 0xFF) - 0x80), ((java_int(-75) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 9, 80, 76, 84, 69, ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), 106, 106, 106, ((java_int(-44) + 0x80 & 0xFF) - 0x80), 13, ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-24) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 42, 73, 68, 65, 84, 120, ((java_int(-38) + 0x80 & 0xFF) - 0x80), 99, 96, 90, ((java_int(-59) + 0x80 & 0xFF) - 0x80), ((java_int(-64) + 0x80 & 0xFF) - 0x80), 32, ((java_int(-63) + 0x80 & 0xFF) - 0x80), 48, ((java_int(-127) + 0x80 & 0xFF) - 0x80), 65, ((java_int(-127) + 0x80 & 0xFF) - 0x80), 65, ((java_int(-127) + 0x80 & 0xFF) - 0x80), 41, ((java_int(-127) + 0x80 & 0xFF) - 0x80), ((java_int(-31) + 0x80 & 0xFF) - 0x80), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, ((java_int(-6) + 0x80 & 0xFF) - 0x80), ((java_int(-63) + 0x80 & 0xFF) - 0x80), 80, ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-64) + 0x80 & 0xFF) - 0x80), ((java_int(-76) + 0x80 & 0xFF) - 0x80), ((java_int(-118) + 0x80 & 0xFF) - 0x80), 1, 0, 113, 24, 5, 61, 73, ((java_int(-68) + 0x80 & 0xFF) - 0x80), ((java_int(-100) + 0x80 & 0xFF) - 0x80), 98, 0, 0, 0, 0, 73, 69, 78, 68, ((java_int(-82) + 0x80 & 0xFF) - 0x80), 66, 96, ((java_int(-126) + 0x80 & 0xFF) - 0x80)}
    self.radioOn = {jt = "B", ((java_int(-119) + 0x80 & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, ((java_int(-44) + 0x80 & 0xFF) - 0x80), ((java_int(-62) + 0x80 & 0xFF) - 0x80), ((java_int(-97) + 0x80 & 0xFF) - 0x80), ((java_int(-75) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-1) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), ((java_int(-69) + 0x80 & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, ((java_int(-103) + 0x80 & 0xFF) - 0x80), 14, ((java_int(-47) + 0x80 & 0xFF) - 0x80), 0, 0, 0, 50, 73, 68, 65, 84, 120, ((java_int(-38) + 0x80 & 0xFF) - 0x80), 5, ((java_int(-63) + 0x80 & 0xFF) - 0x80), 65, 13, 0, 32, 12, 4, ((java_int(-63) + 0x80 & 0xFF) - 0x80), ((java_int(-19) + 0x80 & 0xFF) - 0x80), ((java_int(-11) + 0x80 & 0xFF) - 0x80), ((java_int(-117) + 0x80 & 0xFF) - 0x80), 1, 18, 68, ((java_int(-100) + 0x80 & 0xFF) - 0x80), 10, 52, 19, 94, 72, 64, 17, 101, ((java_int(-122) + 0x80 & 0xFF) - 0x80), 44, ((java_int(-44) + 0x80 & 0xFF) - 0x80), ((java_int(-29) + 0x80 & 0xFF) - 0x80), 98, ((java_int(-52) + 0x80 & 0xFF) - 0x80), 89, 77, ((java_int(-102) + 0x80 & 0xFF) - 0x80), 40, 2, 85, ((java_int(-95) + 0x80 & 0xFF) - 0x80), ((java_int(-73) + 0x80 & 0xFF) - 0x80), ((java_int(-63) + 0x80 & 0xFF) - 0x80), ((java_int(-104) + 0x80 & 0xFF) - 0x80), ((java_int(-63) + 0x80 & 0xFF) - 0x80), 37, ((java_int(-117) + 0x80 & 0xFF) - 0x80), 15, ((java_int(-40) + 0x80 & 0xFF) - 0x80), 119, 10, 41, 78, 26, ((java_int(-79) + 0x80 & 0xFF) - 0x80), 59, 0, 0, 0, 0, 73, 69, 78, 68, ((java_int(-82) + 0x80 & 0xFF) - 0x80), 66, 96, ((java_int(-126) + 0x80 & 0xFF) - 0x80)}
    self.midpUtil = MIDPUtil.getInstance()
    self.imgMultiOffO = self.midpUtil:createImageFromByteArray(self.multiOff, 0, (self.multiOff.n or #self.multiOff))
    self.imgMultiOnO = self.midpUtil:createImageFromByteArray(self.multiOn, 0, (self.multiOn.n or #self.multiOn))
    self.imgRadioOffO = self.midpUtil:createImageFromByteArray(self.radioOff, 0, (self.radioOff.n or #self.radioOff))
    self.imgRadioOnO = self.midpUtil:createImageFromByteArray(self.radioOn, 0, (self.radioOn.n or #self.radioOn))
    self.imgMultiOff = self.imgMultiOffO
    self.imgMultiOn = self.imgMultiOnO
    self.imgRadioOff = self.imgRadioOffO
    self.imgRadioOn = self.imgRadioOnO
    self.imageArray = {self.imgMultiOff, self.imgMultiOn, self.imgRadioOff, self.imgRadioOn}
end

function ChoiceGroupImageFactory._jinit(self)
    ChoiceGroupImageFactory._init_fields(self)
    return self
end

function ChoiceGroupImageFactory.new()
    return ChoiceGroupImageFactory._jinit(setmetatable({}, ChoiceGroupImageFactory))
end


function ChoiceGroupImageFactory.getInstance()
        return ChoiceGroupImageFactory.instance_f
end


function ChoiceGroupImageFactory:getImageArray()
        return self.imageArray
end


function ChoiceGroupImageFactory:init(imageArray)
        self.imgMultiOff = imageArray[1]
        self.imageArray[1] = self.imgMultiOff
        self.imgMultiOn = imageArray[2]
        self.imageArray[2] = self.imgMultiOn
        self.imgRadioOff = imageArray[3]
        self.imageArray[3] = self.imgRadioOff
        self.imgRadioOn = imageArray[4]
        self.imageArray[4] = self.imgRadioOn
end

ChoiceGroupImageFactory.instance_f = ChoiceGroupImageFactory.new()

return ChoiceGroupImageFactory

