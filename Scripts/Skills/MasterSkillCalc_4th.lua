-- // ============================================================
-- // == INTERNATIONAL GAMING CENTER NETWORK
-- // == www.igcn.mu
-- // == (C) 2010-2023 IGC-Network (R)
-- // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- // == File is a part of IGCN Group MuOnline Server files.
-- // ============================================================

-- MasterSkillCalc Control Script, Lua v5.3
-- Skill Tree Skill Configuration (Result, Time) - Can be modified to adjust for own needs

-- SkillID refers to Index of skill in \Data\Skills\SkillList.txt

-- Character Classes
CLASS_WIZARD = 0
CLASS_KNIGHT = 1
CLASS_ELF = 2
CLASS_GLADIATOR = 3
CLASS_DARKLORD = 4
CLASS_SUMMONER = 5
CLASS_RAGEFIGHTER = 6
CLASS_GROWLANCER = 7
CLASS_RUNEWIZARD = 8
CLASS_SLAYER = 9
CLASS_GUNCRUSHER = 10
CLASS_LIGHTWIZARD = 11
CLASS_LEMURIAMAGE = 12
CLASS_ILLUSIONKNIGHT = 13
CLASS_ALCHEMIST = 14
CLASS_CRUSADER = 15 

-- SkillID: 1078, 1088, Evil Spirit Enhancement Skill -- Agregado IMA 02/22/2021
function EvilSpiritCalc_4thEnchant(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = 0
 
 	if (Class == CLASS_WIZARD) then
		OutDamage = InDamage * 1.2
	elseif (Class == CLASS_GLADIATOR) then
		OutDamage = InDamage * 0.9
	end
 
 return OutDamage
end

-- BM SKILLS
function DeathStab_4thEnchant_Knight(InDamage, Energy)
	OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 165)
	
	return OutDamage
end

function AngerBlow_4thEnchant(Class, InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 120)
	
	return OutDamage
end

function FireBlow_4thEnchant_Knight(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 140)

	return OutDamage
end

function StrikeOfDestruction_4thEnchant_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 100)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 100)
    elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 100)
	elseif (BarrageCount == 4) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 100)
	end

	return OutDamage
end

-- SkillID: 1203, Sword Blow Enhancement Skill
function SwordBlow_4thEnchant_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 0.37) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 0.37) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 0.37) * (Energy / 327 + 200) / 150)
	elseif (BarrageCount == 4) then
		OutDamage = ((InDamage * 0.37) * (Energy / 327 + 200) / 150)
	end

	return OutDamage
end

-- SkillID: 1204, Solid Protection Enhanced
function SolidProtection_4thEnchant_Knight(NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local AbsorbHP = 2.21
	local ConvertDamage = 2.21
	local IncAtkPower = 2.21
	local Duration = 180
	
	return AbsorbHP, IncAtkPower, ConvertDamage, Duration
end

-- MG SKILLS 
function FireBlood_4thEnchant_Gladiator(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.48
	local SuccessRate = 6
	local DebuffDamage = Strength / 10
	local DebuffTime = 10
	
	return OutDamage, SuccessRate, DebuffDamage, DebuffTime
end

function IceBlood_4thEnchant_Gladiator(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.3
	local SuccessRate = 6
	local DebuffTime = 10
	
	return OutDamage, SuccessRate, DebuffTime
end


function FireSlash_4thEnchant_Gladiator(InDamage, Strength, Energy, BarrageCount)
    local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 330
    
    if (BarrageCount == 0) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 330
    elseif (BarrageCount == 1) then
																				  
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 330
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 330
    elseif (BarrageCount == 3) then
														   
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 330
    end
	return OutDamage
end

function GiganticStorm_4thEnchant_Gladiator(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.96
 
 return OutDamage
end

function DarkBlast_4thEnchant_Gladiator(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.43
	
	return OutDamage
end

-- SkillID: 1214, Chaos Blade Enhancement
function ChaosBlade_4thEnchant_Gladiator(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
   local OutDamage = 0

    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.28
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.28
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.28
	elseif(BarrageCount == 4) then -- Explosion
		OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.28
    end
    
    return OutDamage
end

-- SkillID: 2015, Havok Spear Enhancement
function HavokSpear_4thEnchant_Gladiator(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
    local OutDamage = 0

    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.37
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.37
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.37
	elseif(BarrageCount == 4) then -- Explosion
		OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.37
    end
    
    return OutDamage
end


-- Dark Lord Skills

function WindSoul_4thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
        OutDamage = InDamage * 0.25
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 0.25
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 0.25
    elseif (BarrageCount == 4) then
        OutDamage = InDamage * 0.25
    end
	
	return OutDamage
end

function ChaoticDiseier_4thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.21
	
	return OutDamage
end

function FireBurst_4thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.22
	
	return OutDamage
end

-- SkillID: 1240, Spirit Blast Enhancement Skill
function SpiritBlast_4thEnchant_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.18
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.18
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 0.18
	end

	return OutDamage
end


-- Grow Lancer Skills

function Breche_4thEnchant_Lancer(InDamage, Strength, SkillTreeBonus)
	local OutDamage = InDamage * 0.9

	return OutDamage
end

function MagicPin_4thEnchant_Lancer(InDamage, Dexterity, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 400
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 400
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 400
	elseif (BarrageCount == 4) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 400
	elseif (BarrageCount == 5) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 400
	end

	return OutDamage
end

function ShiningPeak_4thEnchant_Lancer(InDamage, Strength, Dexterity, SkillTreeBonus_Retailation, SkillTreeBonus_Rage)
    local OutDamage = InDamage * (((Strength / 327 + 200 + SkillTreeBonus_Retailation) + (Dexterity / 327 + 200 + SkillTreeBonus_Rage)) * 0.8) / 400
	OutDamage = OutDamage / 3
	--local OutDamage = (InDamage * 2.05) * (Dexterity / 327 + 200) / 1476.0
	
	return OutDamage
end

function Oversting_4thEnchant_Lancer(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Dexterity / 327 + 200 + SkillTreeBonus) / 260

	return OutDamage
end

function WildBreath_4thEnchant_Lancer(InDamage, Strength, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Strength / 327 + 200 + SkillTreeBonus) / 310

	return OutDamage
end

-- Rage Fighter Skills

function SpiritHook_4thEnchant_Fighter(InDamage, Vitality, Class)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 280.0)
    
	return OutDamage
end

function DarkSide_4thEnchant_Fighter(InDamage, Dexterity, Energy)
	local OutDamage = (Dexterity / 280 + InDamage + Energy / 327) * (Dexterity / 280 + Energy / 327 + 200) / 370.0
 
	return OutDamage
end

function DragonRoar_4thEnchant_Fighter(InDamage, Energy)
	local OutDamage = (InDamage + Energy / 327) * (Energy / 327 + 200) / 290.0
 
	return OutDamage
end

-- Elf Skills

function MultiShot_4thEnchant_Elf(InDamage, Dexterity, Energy)
 local OutDamage = InDamage * 0.85
 
 return OutDamage
end


function TripleShot_4thEnchant_Elf(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.75
 
 return OutDamage
end

function FocusShot_4thEnchant_Elf(InDamage, Strength, Dexterity, Energy)
	local OutDamage = (((InDamage * 1.0) *  (Energy / 280 + 200 )) / 120)
	
	return OutDamage
end

-- Dark Wizard Skills

function MeteorStorm_4thEnchant_Wizard(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 1.7
end

function MeteorStrike_4thEnchant_Wizard(InDamage, Energy)
	local OutDamage = InDamage * 2.0
	return OutDamage
end

-- Summoner Skills

function LightningShock_4thEnchant_Summoner( InDamage, Energy )
	local OutDamage = InDamage * 1.9
	
	return OutDamage
end

function FireBeast_4thEnchant_Summoner(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 1.81
end

function AquaBeast_4thEnchant_Summoner(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 1.81
end



-- Rune Wizard Skills

function MagicArrow_4thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 720
	
	return OutDamage
end

function LightningStorm_4thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 670
	
	return OutDamage 
end

function RunicSpear_4thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 690
	
	return OutDamage
end

function RunePhrase_4thEnchant_RuneWizard(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 670
	
	return OutDamage
end

-- SkillID: 1155, Death Scythe Enhancement
function DeadScythe_4thEnchant_Summoner(InDamage, TargetClass, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 1.05
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 1.07
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 1.09
	elseif (BarrageCount == 4) then
		OutDamage = InDamage * 1.11
	elseif (BarrageCount == 5) then
		OutDamage = InDamage * 1.13
	end

	return OutDamage
end


-- Slayer Skills

function SwordInertia_4thEnchant_Slayer(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * (Dexterity / 327 + 100) / 240
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end	

function BatFlock_4thEnchant_Slayer(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * ((Dexterity / 327 + 200) / 240.0)
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end	

function PierceAttack_4thEnchant_Slayer(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * ((Dexterity / 327 + 200) / 190)
	return OutDamage * 0.38
end			


-- SkillID: 1211, Dark Plasma Enhancement Skill
function DarkPlasma_4thEnchant_GunCrusher(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
		OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 160

	return OutDamage
end

-- SkillID: 1212, Ice Blast Enhancement Skill
function IceBlast_4thEnchant_GunCrusher(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
		OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 100
	
	return OutDamage
end

-- SkillID: 1213, Busting Flare Enhancement Skill
function BurstingFlare_4thEnchant_GunCrusher(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, IsShockwave)
	local OutDamage = 0

    if (IsShockwave == 1) then
        OutDamage = (InDamage * 0.83) * ((Energy / 320) + (Dexterity / 280) + 120) / 95
        return OutDamage
    end

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 95
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.81) * ((Energy / 320) + (Dexterity / 280) + 120) / 95
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 0.82) * ((Energy / 320) + (Dexterity / 280) + 120) / 95
	end
	
	return OutDamage
end		

-- SkillID: 1217, Marvel Burst Enhancement Skill
function LemuriaMageMarvelBurst_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 110

	return OutDamage
end

-- SkillID: 1218, Unleash Marvel Enhancement Skill
function LemuriaMageUnleashMarvel_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 90

	return OutDamage
end

-- SkillID: 1219, Ultimate Force Enhancement Skill
function LemuriaMageUltimateForce_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 90
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 90
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 90
	end

	return OutDamage
end

-- SkillID: 1220, Shining Bird Enhancement Skill
function LightWizardShiningBird_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 180
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 180
	end

	return OutDamage
end

-- SkillID: 1221, Dragon Violent Enhancement Skill
function LightWizardDragonViolent_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 170
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 170
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 170
	end

	return OutDamage
end

-- SkillID: 1216, Spear Storm Enhancement Skill
function LightWizardSpearStorm_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 160
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 160
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 160
	end
    
     --LogAdd(string.format('[SPEARSTORM] Daño: %d - Golpe: %d - Daño devuelto: %f', InDamage, BarrageCount, OutDamage))

	return OutDamage
end

-- SkillID: 1224, Improve Elemental Attack Power Enhancement
function ElementalAttack_4thEnchant_Elf(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy, InEffect, InTime)
	SkillEffect = InEffect -- result of formula 36 from FormulaData.xml
	SkillTime = InTime -- result of formula 37 from FormulaData.xml

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = InEffect
		elseif (Class == CLASS_ELF) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = InEffect
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = InEffect
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = InEffect
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = InEffect
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = InEffect
		end
	elseif (Index == TargetIndex) then
		SkillEffect = InEffect
	end

	return SkillEffect, SkillTime
end

-- SkillID: 1225, Improve Elemental Defense Enhancement
function ElementalDefense_4thEnchant_Elf(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy, InEffect, InTime)
	SkillEffect = InEffect -- result of formula 38 from FormulaData.xml
	SkillTime = InTime -- result of formula 37 from FormulaData.xml

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = InEffect
		elseif (Class == CLASS_ELF) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = InEffect
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = InEffect
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = InEffect
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = InEffect
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = InEffect
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = InEffect
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = InEffect
		end
	elseif (Index == TargetIndex) then
		SkillEffect = InEffect
	end

	return SkillEffect, SkillTime
end

-- SkillID: 1230, Bless Enhancement Skill
function Bless_4thEnchant_Elf(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect = Energy / 20

	return SkillEffect
end

-- SkillID: 1222, Raining Arrow Enhancement Skill
function ElfRainingArrow_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage

	if (BarrageCount == 1) then
        OutDamage = InDamage * 0.78
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 0.78
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 0.78
	elseif (BarrageCount == 4) then
        OutDamage = InDamage * 0.78
	elseif (BarrageCount == 5) then
        OutDamage = InDamage * 0.78
    end

	return OutDamage
end

-- SkillID: 1223, Holy Bolt Enhancement Skill
function ElfHolyBolt_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage

	if (BarrageCount == 1) then
        OutDamage = InDamage
    elseif (BarrageCount == 2) then
        OutDamage = InDamage
    elseif (BarrageCount == 3) then
        OutDamage = InDamage
	elseif (BarrageCount == 4) then
        OutDamage = InDamage 
    end

	return OutDamage
end

-- SkillID: 1226, Healing Enhancement Skill
function Heal_4thEnchant_Elf(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_ELF) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = Energy / 5 + 5	
		elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = Energy / 5 + 5	
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = Energy / 5 + 5
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = Energy / 5 + 5
		end
	elseif (Index == TargetIndex) then
		SkillEffect = Energy / 5 + 5
	end

	return SkillEffect
end

-- SkillID: 1227, Party Healing Enhancement
function PartyHealing_4thEnchant_Elf(Strength, Dexterity, Vitality, Energy)
	local HP = Energy / 6 + 6

	return HP
end

-- SkillID: 1228, Attack Enhancement Skill
function Attack_4thEnchant_Elf(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 3 + Energy / 43.8
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 14
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 14
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 14
	end

	return SkillEffect, SkillTime
end

-- SkillID: 1229, Defense Enhancement Skill
function Defense_4thEnchant_Elf(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 16
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 16
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 16
	end

	return SkillEffect, SkillTime
end

-- SkillID: 1231, Charge Slash Enhancement Skill
function IllusionKnightChargeSlash_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 240;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 240;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 240;
	end

	return OutDamage
end

-- SkillID: 1233, Wind Glaive Enhancement Skill
function IllusionKnightWindGlaive_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	elseif (BarrageCount == 4) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	end

	return OutDamage
end

-- SkillID: 1233, Blade Storm Enhancement Skill
function IllusionKnightBladeStorm_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 200;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 200;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 200;
	elseif (BarrageCount == 4) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 200;
	elseif (BarrageCount == 5) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 200;
	end

	return OutDamage
end

-- SkillID: 1237, Alchemy: Angel Homunculus Enhancement Skill
function AlchemistAngelHomunculus_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 100

	return OutDamage
end


-- SkillID: 1238, Alchemy: Ignition Bomber Enhancement Skill
function AlchemistIgnitionBomber_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 95

	return OutDamage
end

-- SkillID: 1239, Alchemy: Countess Weapon Enhancement Skill
function AlchemistCountlessWeapon_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 70

	return OutDamage
end

-- SkillID: 1506, Divine Fall Enhancement Skill
function CrusaderDivineFall_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage
	
	return OutDamage * 0.128
end

-- SkillID: 1507, Holly Sweep Enhancement Skill
function CrusaderHollySweep_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage
	
	return OutDamage * 0.233
end

-- SkillID: 1508, Secred Impact Enhancement Skill
function CrusaderSacredImpact_4thEnchant_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.19
	
	return OutDamage
end