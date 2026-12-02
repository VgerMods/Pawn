-- Pawn by Vger-Azjol-Nerub
-- www.vgermods.com
-- © 2006-2026 Travis Spomer.  This mod is released under the Creative Commons Attribution-NonCommercial-NoDerivs 3.0 license.
-- See Readme.md for more information.

--
-- Useful helpers that everything else depends on
------------------------------------------------------------

PawnCore = {}

-- What version is this?
local BuildNumber = select(4, GetBuildInfo())
PawnCore.IsMainline = BuildNumber >= 90000 -- deprecated; use IsShadowlandsOrLater or similar
PawnCore.IsClassic = (WOW_PROJECT_ID == WOW_PROJECT_CLASSIC) -- Classic Era; does not include Forever or later Classic versions
PawnCore.IsForever = BuildNumber > 16000 and BuildNumber < 20000
PawnCore.IsBurningCrusade = (WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC and LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_BURNING_CRUSADE) -- includes pre-patch
PawnCore.IsWrath = (WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC and LE_EXPANSION_WRATH_OF_THE_LICH_KING and LE_EXPANSION_LEVEL_CURRENT >= LE_EXPANSION_WRATH_OF_THE_LICH_KING) or (WOW_PROJECT_WRATH_CLASSIC and WOW_PROJECT_ID == WOW_PROJECT_WRATH_CLASSIC) -- includes pre-patch
PawnCore.IsCataclysm = (WOW_PROJECT_CATACLYSM_CLASSIC and WOW_PROJECT_ID == WOW_PROJECT_CATACLYSM_CLASSIC) -- includes pre-patch
PawnCore.IsMists = (WOW_PROJECT_MISTS_CLASSIC and WOW_PROJECT_ID == WOW_PROJECT_MISTS_CLASSIC) -- includes pre-patch
PawnCore.IsDraenor = BuildNumber >= 60000 and BuildNumber < 70000
PawnCore.IsDraenorOrLater = BuildNumber >= 60000
PawnCore.IsLegion = BuildNumber >= 70000 and BuildNumber < 80000
PawnCore.IsLegionOrLater = BuildNumber >= 70000
PawnCore.IsBattle = BuildNumber >= 80000 and BuildNumber < 90000
PawnCore.IsBattleOrLater = BuildNumber >= 80000
PawnCore.IsShadowlands = BuildNumber >= 90000 and BuildNumber < 100000
PawnCore.IsShadowlandsOrLater = BuildNumber >= 90000
PawnCore.IsDragonflight = BuildNumber >= 100000 and BuildNumber < 110000
PawnCore.IsDragonflightOrLater = BuildNumber >= 100000
PawnCore.IsWarWithin = BuildNumber >= 110000 and BuildNumber < 120000
PawnCore.IsWarWithinOrLater = BuildNumber >= 110000
PawnCore.IsMidnight = BuildNumber >= 120000 and BuildNumber < 130000
PawnCore.IsMidnightOrLater = BuildNumber >= 120000

PawnCore.SecretRestrictions = PawnCore.IsMidnightOrLater or PawnCore.IsForever
PawnCore.DeathKnightsExist = PawnCore.IsWrath or PawnCore.IsCataclysm or PawnCore.IsMists or PawnCore.IsDraenorOrLater
PawnCore.MonksExist = PawnCore.IsMists or PawnCore.IsDraenorOrLater
PawnCore.DemonHuntersExist = PawnCore.IsLegionOrLater
PawnCore.EvokersExist = PawnCore.IsDragonflightOrLater
PawnCore.SpecsExist = PawnCore.IsMists or PawnCore.IsDraenorOrLater
PawnCore.RangedSlotExists = PawnCore.IsClassic or PawnCore.IsForever or PawnCore.IsBurningCrusade or PawnCore.IsWrath or PawnCore.IsCataclysm
PawnCore.ArtifactsExist = PawnCore.IsLegionOrLater
PawnCore.EquipmentSetsExist = PawnCore.IsWrath or PawnCore.IsCataclysm or PawnCore.IsMists or PawnCore.IsDraenorOrLater
PawnCore.ReforgingExists = PawnCore.IsCataclysm or PawnCore.IsMists

-- Armor specialization details
if PawnCore.IsLegionOrLater then
	-- From Legion onward, there's no minimum level for wearing your class's best armor.
	PawnBestArmorMinimumLevel = 0
else
	-- In Classic, the best armor for mail and plate classes wasn't available until level 40.
	PawnBestArmorMinimumLevel = 40
end

if PawnCore.IsShadowlandsOrLater then
	-- From Cataclysm onward, armor specializations heavily penalize using the wrong armor type starting at level 50, changed to 27 in Shadowlands. https://wowpedia.fandom.com/wiki/Armor_Skills
	PawnArmorSpecializationLevel = 27
elseif PawnCore.IsCataclysm or PawnCore.IsMists or PawnCore.IsDraenorOrLater then
	PawnArmorSpecializationLevel = 50
else
	PawnArmorSpecializationLevel = nil
end

-- Common colors
PawnCore.Color = {}

PawnCore.Color.Reset = "|r"

PawnCore.Color.Blue = "|cff8ec3e6"
PawnCore.Color.BlueR = 142 / 255
PawnCore.Color.BlueG = 195 / 255
PawnCore.Color.BlueB = 230 / 255

PawnCore.Color.DarkBlue = "|cff6a92ac"
PawnCore.Color.DarkBlueR = 106 / 255
PawnCore.Color.DarkBlueG = 146 / 255
PawnCore.Color.DarkBlueB = 172 / 255

PawnCore.Color.Green = "|cffb4fe2c"
PawnCore.Color.GreenR = 180 / 255
PawnCore.Color.GreenG = 255 / 255
PawnCore.Color.GreenB = 44 / 255

PawnCore.Color.Orange = "|cfffecf38"
PawnCore.Color.OrangeR = 255 / 255
PawnCore.Color.OrangeG = 207 / 255
PawnCore.Color.OrangeB = 56 / 255

PawnCore.Color.Lemon = "|cfffffdd0"
PawnCore.Color.LemonR = 255 / 255
PawnCore.Color.LemonG = 253 / 255
PawnCore.Color.LemonB = 208 / 255

PawnCore.Color.Salmon = "|cfffe8460"
PawnCore.Color.SalmonR = 255 / 255
PawnCore.Color.SalmonG = 132 / 255
PawnCore.Color.SalmonB = 96 / 255

PawnCore.Color.Beige = "|cffe0dec8"
PawnCore.Color.BeigeR = 224 / 255
PawnCore.Color.BeigeG = 222 / 255
PawnCore.Color.BeigeB = 200 / 255

PawnCore.Color.White = "|cffffffff"
PawnCore.Color.WhiteR = 255 / 255
PawnCore.Color.WhiteG = 255 / 255
PawnCore.Color.WhiteB = 255 / 255

PawnCore.Color.Grey = "|cff909090"
PawnCore.Color.GreyR = 144 / 255
PawnCore.Color.GreyG = 144 / 255
PawnCore.Color.GreyB = 144 / 255

PawnCore.Color.Silver = "|cffc0c0c0"
PawnCore.Color.SilverR = 192 / 255
PawnCore.Color.SilverG = 192 / 255
PawnCore.Color.SilverB = 192 / 255

PawnCore.Color.Black= "|cff000000"
PawnCore.Color.BlackR = 0 / 255
PawnCore.Color.BlackG = 0 / 255
PawnCore.Color.BlackB = 0 / 255

PawnCore.MoneyColor = {}
PawnCore.MoneyColor.Gold = "|cffecda90"
PawnCore.MoneyColor.Silver = "|cffd7d5d8"
PawnCore.MoneyColor.Copper = "|cffe2ad8e"


-- Displays a standard PawnCore message.
function PawnCore.Message(Text)
	if DEFAULT_CHAT_FRAME then
		DEFAULT_CHAT_FRAME:AddMessage(PawnCore.Color.Orange .. tostring(Text))
	elseif SetBasicMessageDialogText then
		SetBasicMessageDialogText(PawnCore.Color.Orange .. tostring(Text))
	end
end

-- Displays a bunch of messages from one string, separated by newlines.
-- Notes:
-- 	* Colors specified at the beginning of Text will not propagate to subsequent lines of Text.
-- 	Use the optional Color parameter instead.
-- 	* Empty lines will be skipped.  Add a space to the line if you want it to be printed.
function PawnCore.MultilineMessage(Text, Color)
	local ColorString = Color
	if not ColorString then ColorString = "" end
	for Line in string.gmatch(Text, "[^\r\n]+") do
		PawnCore.Message(ColorString .. Line)
	end
end

-- Displays a PawnCore error message if the condition is false.
function PawnCore.Assert(Condition, Message)
	-- Possibility: call the assert() function to get a callstack and integrate with mods such as Swatter.
	if not Condition then PawnCore.Fail(Message) end
end

-- Displays a PawnCore error message.
function PawnCore.Fail(Message)
	PawnCore.Message(PawnCore.Color.Salmon .. "ERROR:  " .. PawnCore.Color.White .. tostring(Message))
end

-- Hooks an insecure function.  Similar to the base WoW API's hooksecurefunc.  The hook function will be run
-- after the original function to be hooked, unless Pre is true, in which case the hook will be run first.
-- Valid usage:
-- PawnCore.HookInsecureFunction(Object, FunctionName, Hook, Pre)
-- PawnCore.HookInsecureFunction(FunctionName, Hook, Pre)
function PawnCore.HookInsecureFunction(arg1, arg2, arg3, arg4)
	local TypeOfObject = type(arg1)
	local OldFunction
	if TypeOfObject == "table" then -- Object, FunctionName, Hook, Pre
		OldFunction = arg1[arg2]
		if OldFunction then
			arg1[arg2] = PawnCore.CreateHookFunction(OldFunction, arg3, arg4)
		else
			PawnCore.Fail("PawnCore.HookInsecureFunction: could not find member function '" .. arg2 .. "'.")
		end
	elseif TypeOfObject == "string" then -- FunctionName, Hook, Pre
		OldFunction = getglobal(arg1)
		if OldFunction then
			local Environment = getfenv()
			Environment[arg1] = PawnCore.CreateHookFunction(OldFunction, arg2, arg3)
		else
			PawnCore.Fail("PawnCore.HookInsecureFunction: could not find function '" .. arg1 .. "'.")
		end
	else
		PawnCore.Fail("PawnCore.HookInsecureFunction argument 1 must be table or string, not " .. TypeOfObject .. ".")
	end
end

-- Hooks an insecure script handler.  Works just like HookInsecureFunction(Object, FunctionName, Hook, Pre), except that
-- instead of a function name, a script name is passed.
function PawnCore.HookInsecureScript(Object, ScriptName, Hook, Pre)
	local OldFunction = Object:GetScript(ScriptName)
	if OldFunction then
		Object:SetScript(ScriptName, PawnCore.CreateHookFunction(OldFunction, Hook, Pre))
	else
		Object:SetScript(ScriptName, Hook)
	end
end

-- Internal function used by HookInsecureFunction.
function PawnCore.CreateHookFunction(OldFunction, Hook, Pre)
	if Pre then
		return function(...)
			Hook(...)
			return OldFunction(...)
		end
	else
		return function(...)
			local ReturnValue = OldFunction(...)
			Hook(...)
			return ReturnValue
		end
	end
end

-- Comparer function for use in table.sort that sorts strings alphabetically, ignoring case.
function PawnCore.CaseInsensitiveComparer(a, b)
	return strlower(a) < strlower(b)
end

-- Returns a six-digit hex string for three RGB values 0-1.
function PawnCore.RGBToHex(r, g, b)
	r = r <= 1 and r >= 0 and r or 0
	g = g <= 1 and g >= 0 and g or 0
	b = b <= 1 and b >= 0 and b or 0
	return format("%02x%02x%02x", r * 255, g * 255, b * 255)
end

-- Returns RGB values 0-1 for a six-digit hex string, or nil if unsuccessful.
function PawnCore.HexToRGB(hex)
	if not hex or strlen(hex) ~= 6 then return end
	local r, g, b = strsub(hex, 1, 2), strsub(hex, 3, 4), strsub(hex, 5, 6)
	r, g, b = r or 0, g or 0, b or 0
	return tonumber(r, 16) / 255, tonumber(g, 16) / 255, tonumber(b, 16) / 255
end

-- Same as strfind, but finds the last occurrence of a substring.  The substring to find must be
-- no more than two characters.
function PawnCore.StringFindReverse(str, find)
	local FindLen = strlen(find)
	PawnCore.Assert(FindLen == 1 or FindLen == 2, "The substring to find must be one or two characters in length.")
	local FindByte, FindByte2 = strbyte(find, 1, 2)
	local StringLength = strlen(str)
	local i
	for i = StringLength, 1, -1 do
		if strbyte(str, i) == FindByte and (FindByte2 == nil or strbyte(str, i + 1) == FindByte2) then return i end
	end
	return nil
end

-- Returns a string representation of a number to a maximum of one decimal place.  If the number passed is nil, nil is returned.
function PawnCore.FormatShortDecimal(Number)
	if Number == nil then
		return nil
	elseif Number >= 1000 then
		return BreakUpLargeNumbers(floor(Number + .5))
	elseif abs(Number - floor(Number)) < .0001 then
		return tostring(Number)
	else
		return format("%.1f", Number)
	end
end

-- Returns a string representation of a number to a maximum of one decimal place.  If the number is long, it is shortened using
-- an abbreviation like "12.3k" so that it fits in a small space.   If the number passed is nil, nil is returned.
function PawnCore.FormatCompactDecimal(Number)
	if Number == nil then
		return nil
	elseif Number >= 1000000000 then
		return format("%.1fb", Number / 1000000000)
	elseif Number >= 1000000 then
		return format("%.1fm", Number / 1000000)
	elseif Number >= 10000 then
		return format("%.1fk", Number / 1000)
	elseif Number >= 1000 then
		return BreakUpLargeNumbers(floor(Number + .5))
	elseif abs(Number - floor(Number)) < .0001 then
		return tostring(Number)
	else
		return format("%.1f", Number)
	end
end

-- Returns a string representation of a number with no decimal places.  If the number passed is nil, nil is returned.
function PawnCore.FormatInteger(Number)
	if Number == nil then
		return nil
	else
		return BreakUpLargeNumbers(floor(Number + .5))
	end
end

function PawnCore.ThrottleDelayCore(Duration, Immediate, Func, arg1)
	if arg1 ~= nil then
		PawnCore.Fail("Throttle and Delay don't support functions with arguments!")
	end
	local ThrottleUntil, WasThrottled
	local TimerCallback = function()
		Func()
		ThrottleUntil = nil
		WasThrottled = nil
	end
	local Throttled = function()
		if (not Immediate) or (ThrottleUntil ~= nil and GetTime() < ThrottleUntil) then
			-- We were called too soon.
			-- Or, if Immediate is true, then delay the first call too.
			if not WasThrottled then
				if ThrottleUntil == nil then ThrottleUntil = GetTime() + Duration end
				C_Timer.After(Duration, TimerCallback)
				WasThrottled = true
			end
		else
			-- It's been long enough, or this is the first call of the sequence.
			ThrottleUntil = GetTime() + Duration
			Func()
		end
	end
	return Throttled
end

-- Returns a version of Function that is called no more often than Duration (in sec).
function PawnCore.Throttle(Duration, Func, arg1)
	return PawnCore.ThrottleDelayCore(Duration, true, Func, arg1)
end

-- Returns a version of Function that delays its own execution by Duration (in sec), and also
-- prevents execution more than once in the same duration.
function PawnCore.Delay(Duration, Func, arg1)
	return PawnCore.ThrottleDelayCore(Duration, false, Func, arg1)
end

-- Returns the index of an item in a table, or nil if it's not in the table.
-- (Keep in mind that this requires iteration!)
function PawnCore.IndexOf(Table, Item)
	-- TODO: Remove this once all supported game versions include table.indexof natively
	if not Item then
		PawnCore.Fail("Can't find the index of nothing.")
	end
	for ThisIndex, ThisItem in pairs(Table) do
		if ThisItem == Item then return ThisIndex end
	end
end

-- Returns a shallow copy of a table (tables inside the table being copied will reuse references).
-- Metatables are ignored.
function PawnCore.ShallowCopy(Table)
	if type(Table) ~= "table" then return Table end
	local Copy = { }
	for Key, Value in pairs(Table) do
		Copy[Key] = Value
	end
	return Copy
end

local function DeepCopyCore(Table)
	if type(Table) ~= "table" then return Table end
	local Copy = { }
	for Key, Value in pairs(Table) do
		Copy[Key] = PawnCore.DeepCopy(Value)
	end
	return Copy
end

-- Recursively builds a deep copy of a table (tables inside the table being copied will also be copied).
-- Will stack overflow on tables with circular references. Metatables are ignored.
function PawnCore.DeepCopy(Table)
	return DeepCopyCore(Table)
end
