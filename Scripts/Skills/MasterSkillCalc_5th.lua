-- // ============================================================
-- // == INTERNATIONAL GAMING CENTER NETWORK
-- // == www.igcn.mu
-- // == (C) 2010-2024 IGC-Network (R)
-- // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- // == File is a part of IGCN Group MuOnline Server files.
-- // ============================================================

-- MasterSkillCalc Control Script, Lua v5.2
-- Skill Tree Skill Configuration (Result, Time) - Can be modified to adjust for own needs

-- SkillID refers to Index of skill in \Data\Skills\SkillList.txt

-- Character Classes
CLASS_WIZARD                                          = 0
CLASS_KNIGHT                                          = 1
CLASS_ELF                                             = 2
CLASS_GLADIATOR                                       = 3
CLASS_DARKLORD                                        = 4
CLASS_SUMMONER                                        = 5
CLASS_RAGEFIGHTER                                     = 6
CLASS_GROWLANCER									  = 7
CLASS_RUNEWIZARD									  = 8
CLASS_SLAYER									  	  = 9
CLASS_GUNCRUSHER									  = 10
CLASS_LIGHTWIZARD									  = 11
CLASS_LEMURIAMAGE									  = 12
CLASS_ILLUSIONKNIGHT								  = 13
CLASS_ALCHEMIST										  = 14	
CLASS_CRUSADER = 15

-- SkillID: 2037, Meteor Storm of Gale
function MeteorStorm_5thEnchant_Wizard(InDamage, Energy)
	local OutDamage = InDamage * 1.8
	
	return OutDamage
end

-- SkillID: 2040, Sword Blow of Saturation
function SwordBlow_5thEnchant_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 4) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 5) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 150)
	end

	return OutDamage
end

-- SkillID: 2043, Destruction of Gale
function StrikeOfDestruction_5thEnchant_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 90)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 90)
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 90)
	elseif (BarrageCount == 4) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 90)
	elseif (BarrageCount == 5) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 90)
	end

	return OutDamage
end

-- SkillID: 2044, Raining Arrow of Saturation
function RainingArrow_5thEnchant_Elf(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage
	
	if (BarrageCount == 1) then
        OutDamage = InDamage * 1.22
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 1.22
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 1.22
	elseif (BarrageCount == 4) then
        OutDamage = InDamage * 1.22
	elseif (BarrageCount == 5) then
        OutDamage = InDamage * 1.22
	elseif (BarrageCount == 6) then
        OutDamage = InDamage * 1.22
    end
	
	return OutDamage
end

-- SkillID: 2047, Holy Bolt of Gale
function HolyBolt_5thEnchant_Elf(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage
	
	if (BarrageCount == 1) then
        OutDamage = InDamage * 1.6
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 1.6
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 1.6
	elseif (BarrageCount == 4) then
        OutDamage = InDamage * 1.6
	elseif (BarrageCount == 5) then
        OutDamage = InDamage * 1.6
    end
	
	return OutDamage
end

-- SkillID: 2049, Chaos Blade of Saturation
function ChaosBlade_5thEnchant_Gladiator(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
    local OutDamage = 0
    
    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.5
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.5
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.5
    elseif (BarrageCount == 4) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.5
	elseif (BarrageCount == 5) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.5	
	elseif(BarrageCount == 6) then -- Explosion
		OutDamage = 10000
    end
    return OutDamage
end

-- SkillID: 2051, Havok Spear of Wrath
function HavokSpear_5thEnchant_Gladiator(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
    local OutDamage = 0
    
    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.3
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.3
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.3
    elseif (BarrageCount == 4) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.3
	elseif (BarrageCount == 5) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.3		
	elseif(BarrageCount == 6) then -- Explosion
		OutDamage = 10000
    end
    return OutDamage
end

-- SkillID: 2054, Wind Soul of Saturation
function WindSoul_5thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
        OutDamage = InDamage * 0.29
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 0.29
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 0.29
    elseif (BarrageCount == 4) then
        OutDamage = InDamage * 0.29
	elseif (BarrageCount == 5) then
        OutDamage = InDamage * 0.29
	end
	return OutDamage
end

-- SkillID: 2096, Spirit Blast of Anger
function SpiritBlast_5thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.10
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.10
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 0.10
	elseif (BarrageCount == 4) then
		OutDamage = InDamage * 0.10
	end

	return OutDamage
end

-- SkillID: 2058, Fire Beast of Saturation
function FireBeast_5thEnchant_Summoner(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 2.35
end

-- SkillID: 2060, Death Scythe of Fury
function DeadScythe_5thEnchant_Summoner(InDamage, TargetClass, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 1.2
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 1.22
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 1.24
	elseif (BarrageCount == 4) then
		OutDamage = InDamage * 1.26
	elseif (BarrageCount == 5) then
		OutDamage = InDamage * 1.28
	elseif (BarrageCount == 6) then
		OutDamage = InDamage * 1.3
	end

	return OutDamage
end

-- SkillID: 2061, Dark Side of Saturation
function DarkSide_5thEnchant_Fighter(InDamage, Dexterity, Energy)
	local OutDamage = (Dexterity / 280 + InDamage + Energy / 327) * (Dexterity / 280 + Energy / 327 + 200) / 330.0
 
	return OutDamage
end

-- SkillID: 2063, Spirit Hook of Saturation
function SpiritHook_5thEnchant_Fighter(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 260.0)
	
	return OutDamage
end

-- SkillID: 2065, Oversting of Saturation
function Oversting_5thEnchant_Lancer(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Dexterity / 327 + 200 + SkillTreeBonus) / 240

	return OutDamage
end

-- SkillID: 2089, Wild Breath of Gale
function WildBreath_5thEnchant_Lancer(InDamage, Strength, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Strength / 327 + 200 + SkillTreeBonus) / 300

	return OutDamage
end

-- SkillID: 2068, Lightning Storm of Gale
function LightningStorm_5thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 650
	
	return OutDamage
end

-- SkillID: 2106, Rune Phrase of Saturation
function RunePhrase_5thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 450
	
	return OutDamage
end

-- SkillID: 2071, Pierce Attack of Saturation
function PierceAttack_5thEnchant_Slayer(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * ((Dexterity / 327 + 200) / 300)
	return OutDamage * 0.5
end

-- SkillID: 2073, Bursting Flare of Gale
function BurstingFlare_5thEnchant_GunCrusher(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, IsShockwave)
	local OutDamage = 0

    if (IsShockwave == 1) then
        OutDamage = (InDamage * 0.84) * ((Energy / 320) + (Dexterity / 280) + 120) / 90
        return OutDamage
    end

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 90
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.81) * ((Energy / 320) + (Dexterity / 280) + 120) / 90
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 0.82) * ((Energy / 320) + (Dexterity / 280) + 120) / 90
	elseif (BarrageCount == 4) then -- Shockwave
		OutDamage = (InDamage * 0.83) * ((Energy / 320) + (Dexterity / 280) + 120) / 90
	end
	
	return OutDamage
end

-- SkillID: 2076, Ultimate Storm of Saturation
function UltimateForce_5thEnchant_LemuriaMage(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 85
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 85
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 85
	elseif (BarrageCount == 4) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 85
	end
	
	return OutDamage
end

-- SkillID: 2080, Spear Storm of Saturation
function SpearStorm_5thEnchant_LightWizard(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 150
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 150
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 150
	elseif (BarrageCount == 4) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 150
	end

	return OutDamage
end

-- SkillID: 2082, Blade Storm of Saturation
function BladeStorm_5thEnchant_IllusionKnight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	elseif (BarrageCount == 4) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	elseif (BarrageCount == 5) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	elseif (BarrageCount == 6) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 190;
	end

	return OutDamage
end

-- SkillID: 2094, Fiery Countess Weapon
function AlchemistCountlessWeapon_5thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 50

	return OutDamage
end

-- SkillID: 2109, Sacred Impact of Gale
function SacredImpact_5thEnchant_Crusader(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.36
	
	return OutDamage
end