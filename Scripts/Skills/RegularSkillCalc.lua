-- // ============================================================
-- // == INTERNATIONAL GAMING CENTER NETWORK
-- // == www.igcn.mu
-- // == (C) 2010-2024 IGC-Network (R)
-- // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- // == File is a part of IGCN Group MuOnline Server files.
-- // ============================================================

-- RegularSkillCalc Control Script, Lua v5.3

-- SkillID refers to Index of skill in \Data\Skills\SkillList.txt
-- BuffID refers to \Data\BuffEffectManager.xml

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

-- Target types
TARGET_TYPE_PLAYER = 1
TARGET_TYPE_MONSTER = 2


-- SkillID: 1, Poison
function PoisonCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 2, Meteorite
function MeteoriteCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 3, Lightning
function LightningCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 4, Fire Ball
function FireBallCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 5, Flame
function FlameCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 7, Ice
function IceCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 8, Twister
function TwisterCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 10, Hell Fire
function HellFireCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 11, Power Wave
function PowerWaveCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 12, Aqua Beam
function AquaBeamCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 13, Comet Fall
function CometfallCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 14, Inferno
function InfernoCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 17, Energy Ball
function EnergyBallCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 38, Decay
function DecayCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 39, Ice Storm
function IceStormCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end


-- SkillID: 9, Evil Spirit
function EvilSpiritCalc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = 0
 
 	if (Class == CLASS_WIZARD) then
		OutDamage = InDamage * 1.12
	elseif (Class == CLASS_GLADIATOR) then
		OutDamage = InDamage * 0.7
	elseif (Class == CLASS_RUNEWIZARD) then
		OutDamage = InDamage * 1.0
	end
 
 return OutDamage
end

-- SkillID: 16, Soul Barrier - (Dark Wizard, Soul Master, Grand Master)
function WizardMagicDefense(Index, TargetIndex, Dexterity, Energy)
	local SkillEffect = 11 + Dexterity / 1640
	local SkillTime = Energy / 1000 + 60
	
	if(Index == TargetIndex and SkillEffect > 13) then -- casting spell on yourself
		SkillEffect = 13
	elseif (Index ~= TargetIndex and SkillEffect > 13)  then -- casting spell on others
		SkillEffect = 13
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 233: Expansion of Wizardry - (Dark Wizard, Soul Master, Grand Master, Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function ExpansionWizardryCalc(Class, Energy)
	local SkillEffect = 0
	local SkillTime = 1800

	if (Class == CLASS_WIZARD) then
		SkillEffect = Energy / 9 * 0.20
	elseif (Class == CLASS_RUNEWIZARD) then
		SkillEffect = Energy / 9 * 0.60
	elseif (Class == CLASS_LIGHTWIZARD) then
		SkillEffect = Energy / 9 * 0.20
	elseif (Class == CLASS_LEMURIAMAGE) then
		SkillEffect = Energy / 9 * 0.20
	elseif (Class == CLASS_ALCHEMIST) then
		SkillEffect = Energy / 9 * 0.20
	end

	return SkillEffect, SkillTime
end

-- SkillID: 40, Nova - (Dark Wizard, Soul Master, Grand Master)
function Wizard_NovaSkillCalc(InDamage, Energy)
 local OutDamage = InDamage * 12
 
 return OutDamage
end

-- SkillID: 724, Meteor Strike - (Dark Wizard, Soul Master, Grand Master)
function WizardMeteorStrikeCalcDamage(InDamage, Energy)
	local OutDamage = InDamage * 1.9
	
	return OutDamage
end

-- SkillID: 725, Meteor Storm - (Dark Wizard, Soul Master, Grand Master)
function WizardMeteorStormCalcDamage(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 1.5
end

-- SkillID: 726, Soul Seeker - (Dark Wizard, Soul Master, Grand Master)
function WizardSoulSeekerCalcDamage(InDamage, Energy)
 local OutDamage = InDamage * 1.1
 
 return OutDamage
end

-- SkillID: 19, 20, 21, 22, 23, 41, 43, 44, 49, 57, Falling Slash, Lunge, Uppercut,
-- Cyclone, Slash, Twisting Slash, Death Stab, Crescent Moon Slash, Fire Breath,
-- Spiral Slash
function Knight_Gladiator_CalcSkillBonus(SkillID, Class, InDamage, Strength, Energy)	
	local OutDamage = 0

    if (Class == CLASS_KNIGHT or Class == CLASS_GLADIATOR or Class == CLASS_SLAYER or Class == CLASS_CRUSADER)  then
-- SkillID:	19 Falling Slash	
		if (SkillID == 19) then
			OutDamage = InDamage;
-- SkillID:	20 Lunge		
		elseif (SkillID == 20) then
			OutDamage = InDamage;
-- SkillID:	21 Uppercut		
		elseif (SkillID == 21) then
			OutDamage = InDamage;			
-- SkillID:	22 Cyclone	
		elseif (SkillID == 22) then
			OutDamage = InDamage;
-- SkillID:	23 Slash	
		elseif (SkillID == 23) then
			OutDamage = InDamage;
-- SkillID:	41, Twisting Slash
    elseif (SkillID == 41) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 210)
-- SkillID:	43, Death Stab
    elseif (SkillID == 43) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 180)
        end 
    end
		
	return OutDamage
end

-- SkillID: 42, Anger Blow
function AngerBlow_Calc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = 0
 
 	if (Class == CLASS_KNIGHT) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 140)
	elseif (Class == CLASS_SLAYER) then
		OutDamage = ((InDamage * 1.15) * (Energy / 230 + 200) / 100)
	end
 
 return OutDamage
end

-- SkillID: 48, Swell Life - (Dark Knight, Blade Knight, Blade Master)
function KnightSkillAddLife(Vitality, Energy, PartyBonus)
	local SkillEffect = 1 + Vitality / 5000
	local SkillTime = Energy / 100 + 60
	
	return SkillEffect, SkillTime
end

-- SkillID: 232, Strike of Destruction -(Dark Knight, Blade Knight, Blade Master)
function StrikeOfDestructionCalc(InDamage, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 120)
	
	return OutDamage
end

-- SkillID: 723, Fireblow - (Blade Knight)
function KnightFireBlowCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 170)

	return OutDamage
end

-- SkillID: 1500, Sword's Fury
function KnightSwordAngerCalc(Strength, Dexterity, Vitality, Energy)
	local SkillAddRange = 1
	local SkillTime = -10
	
	return SkillAddRange, SkillTime
end

-- SkillID: 1501, Sword Blow
function SwordBlow_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 155)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 155)
	elseif (BarrageCount == 3) then
		OutDamage = ((InDamage * 0.35) * (Energy / 327 + 200) / 155)
	end

	return OutDamage
end

-- SkillID: 1502, Strong Belief
function KnightStrongBelief(NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local Duration = (NormalLevel + MasterLevel) / 4 + 20
    
    return Duration
end

-- SkillID: 1503, Solid Protection
function KnightSolidProtection (NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local AbsorbHP = 2.21
	local ConvertDamage = 2.21
	local IncAtkPower = 2.21
	local Duration = 180

	return AbsorbHP, IncAtkPower, ConvertDamage, Duration
end

-- SkillID: X, Combo Skill
function ComboSkillDamage(Class, Strength, Dexterity, Vitality, Energy, Command, InDamage)
	local ComboDamage = 0
 
 	if(Class == CLASS_WIZARD) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_KNIGHT) then
		ComboDamage = (Strength * 3) + Dexterity + Energy
	elseif(Class == CLASS_ELF) then 
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_GLADIATOR) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_DARKLORD) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_SUMMONER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_RAGEFIGHTER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_GROWLANCER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_RUNEWIZARD) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_SLAYER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_GUNCRUSHER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_LIGHTWIZARD) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_LEMURIAMAGE) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_ILLUSIONKNIGHT) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_ALCHEMIST) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	elseif(Class == CLASS_CRUSADER) then
		ComboDamage = (Strength * 1.5) + Dexterity + Energy
	end


 return ComboDamage
end

-- SkillID: 2012, Chaos Blade
function GladiatorChaosBlade(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
    local OutDamage = 0

    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.21
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.21
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.35) * (Strength  / 230 + 200) / 100) * 0.21		
	elseif(BarrageCount == 4) then -- Explosion
		OutDamage = 10000
    end
    
    return OutDamage
end

-- SkillID: 2013, Havok Spear
function GladiatorHavokSpear(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
    local OutDamage = 0

    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.23
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.23
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 0.70) * (Energy / 230 + 200) / 100) * 0.23
	elseif(BarrageCount == 4) then -- Explosion
		OutDamage = 10000
    end
    return OutDamage

end

-- SkillID: xxx, Dark Blast - (magic Gladiator)
function GladiatorDarkBlastCalcDamage(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.2
	
	return OutDamage
end
-- SkillID: 46, 51, 52, Starfall, Ice Arrow, Penetration - (Fairy Elf, Muse Elf, High Elf)
function Elf_CalcSkillBonus(SkillID, InDamage, Dexterity, Energy)
	local OutDamage = 0
	
	if (SkillID == 51) then
		OutDamage = ((InDamage * 1.3) *  (Energy / 327 + 200 )) / 100
		
	elseif (SkillID == 52) then
		OutDamage = ((InDamage * 1.3) *  (Energy / 327 + 200 )) / 100	
		end
	
	return OutDamage
end


-- SkillID: 24, Triple-Shot - (Fairy Elf, Muse Elf, High Elf)
function Elf_CalcTripleShot(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.45
 
 return OutDamage
end


-- SkillID: 26, Heal
function ElfHeal(TargetClass, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	
	-- LogAdd(string.format('TargetClass %d Index %d Target %d Ene %d', TargetClass, Index, TargetIndex, Energy))
	
	if (Index ~= TargetIndex) then
		if (TargetClass == CLASS_WIZARD) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_KNIGHT) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_ELF) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_GLADIATOR) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_DARKLORD) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_SUMMONER) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_RAGEFIGHTER) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_GROWLANCER) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_RUNEWIZARD) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_SLAYER) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_GUNCRUSHER) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_LIGHTWIZARD) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_LEMURIAMAGE) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_ALCHEMIST) then
			SkillEffect = Energy / 5 + 50
		elseif (TargetClass == CLASS_CRUSADER) then
			SkillEffect = Energy / 5 + 50
		end
	elseif (Index == TargetIndex) then
		SkillEffect = Energy / 5 + 50
	end
	
	return SkillEffect
end

		

-- SkillID: 28, Greater Damage - (Fairy Elf, Muse Elf, High Elf)
function ElfAttack(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 22
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 20			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 20			
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 22	
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 20
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 20
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 20
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 20
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 20
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 27, Greater Defense - (Fairy Elf, Muse Elf, High Elf)
function ElfDefense(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 23
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 22			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 22	
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 23				
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 22		
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 22
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 22
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 22
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 234, Recovery - (Fairy Elf, Muse Elf, High Elf)
function ElfShieldRecovery(Energy, PlayerLevel)
 local SkillEffect = (Energy * 2.1) + PlayerLevel
 
 return SkillEffect
end

-- SkillID: 235, Multi-Shot - (Fairy Elf, Muse Elf, High Elf) local OutDamage = ((InDamage * 0.6) *  (Energy / 327 + 200 )) / 100
function MultiShotCalc(InDamage, Dexterity, Energy)
 local OutDamage = InDamage * 0.65
 
 return OutDamage
end

-- SkillID: 727, Focus Shot - (Fairy Elf, Muse Elf, High Elf)
function ElfFocusShotCalcDamage(InDamage, Strength, Dexterity, Energy)
	local OutDamage = ((InDamage * 1.0) *  (Energy / 280 + 200 )) / 120
	
	return OutDamage
end

-- SkillID: 2026, Improve Elemental Attack Power
function ElfElementalAttack(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy, InEffect, InTime)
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

-- SkillID: 2027, Improve Elemental Defense
function ElfElementalDefense(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy, InEffect, InTime)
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


-- SkillID: 47, Impale -(Magic Gladiator, Duel Master, Dark Lord, Lord Emperor)
function ImpaleSkillCalc(Class, InDamage, Energy)
	local OutDamage = 0
	
	if (Class == CLASS_GLADIATOR or Class == CLASS_DARKLORD) then
		OutDamage = (InDamage * ( 200 + (Energy / 327))) / 100
	else
		OutDamage = (InDamage * (Energy / 327 + 200)) / 100;
	end
		
	return OutDamage
end

-- SkillID: 55, Fire Slash - (Magic Gladiator, Duel Master)
function GladiatorFireSlash(InDamage, Strength, Energy, BarrageCount)
    local OutDamage = 0
    
    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 370
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 370
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 370
    elseif (BarrageCount == 4) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 370
    end
    return OutDamage
end

-- SkillID: 56, Power Slash - (Magic Gladiator, Duel Master)
function GladiatorPowerSlash(InDamage, Energy)
	local OutDamage = (InDamage * 1) * ( 200 + (Energy / 327 + 200)) / 480;
	
	return OutDamage
end

-- SkillID: 236, Flame Strike - (Magic Gladiator, Duel Master)
function FlameStrikeCalc(InDamage, Energy)
	local OutDamage = InDamage * 1
	
	return OutDamage
end

-- SkillID: 731, Ice Blood
function GladiatorIceBloodCalcDamageAndDot(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.0
	local SuccessRate = 6
	local DebuffTime = 10
	
	return OutDamage, SuccessRate, DebuffTime
end

-- SkillID: 732, Fire Blood
function GladiatorFireBloodCalcDamageAndDot(InDamage, Strength, Energy)
	local OutDamage = InDamage * 1.18
	local SuccessRate = 6
	local DebuffDamage = Strength / 10
	local DebuffTime = 10
	
	return OutDamage, SuccessRate, DebuffDamage, DebuffTime
end


-- SkillID: 237, Gigantic Storm - (Magic Gladiator, Duel Master)
function GiganticStormCalc(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.90
 
 return OutDamage
end

-- SkillID: 724, Meteor Strike - (Magic Gladiator, Duel Master)
function GladiatorMeteorStrikeCalcDamage(InDamage, Energy)
	local OutDamage = InDamage * 1.06
	
	return OutDamage
end

-- SkillID: 60, Force
function LordForceCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.19
	
	return OutDamage
end

-- SkillID: 61, Fire Burst
function LordFireBurstCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.17
	
	return OutDamage
end

-- SkillID: 62, Earth-Shake
function LordEarthShakeCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.03
	
	return OutDamage
end

-- SkillID: 64, Lord Dignity
function LordLordDignity(Strength, Dexterity, Vitality, Energy, Command)
    local SkillEffect = (Command / 25 + Energy / 30) / 10
    local SkillTime = 60 + (Energy / 60.6796296)

    if (SkillEffect > 240) then
        SkillEffect = 10
    elseif (SkillEffect > 216) then
        SkillEffect = 9
    elseif (SkillEffect > 192) then
        SkillEffect = 8
    elseif (SkillEffect > 168) then
        SkillEffect = 7
    elseif (SkillEffect > 144) then
        SkillEffect = 6
    elseif (SkillEffect > 120) then
        SkillEffect = 5
    elseif (SkillEffect > 96) then
        SkillEffect = 4
    elseif (SkillEffect > 72) then
        SkillEffect = 3
    elseif (SkillEffect > 48) then
        SkillEffect = 2
    elseif (SkillEffect > 0) then
        SkillEffect = 1
    end

    return SkillEffect, SkillTime
end

-- SkillID: 65, Electric Spike
function LordElectricSpikeCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 1.40
	
	return OutDamage
end

-- SkillID: 74, Fire Blast
function LordFireBlastCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage
	
	return OutDamage
end

-- SkillID: 78, Fire Scream
function LordFireScreamCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.19
	
	return OutDamage
end

-- SkillID: 238, Chaotic Diseier
function LordChaoticDiseierCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.53
	
	return OutDamage
end

-- SkillID: 737, Wind Soul - (Lord Emperor)
function LordWindSoulCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.62
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.62
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 0.6
	end

	return OutDamage
end

-- SkillID: 2095, Spirit Blast
function LordSpiritBlastCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.42
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.42
	end

	return OutDamage
end

-- SkillID: 214, Drain Life - PVP - (Summoner, Bloody Summoner, Dimension Master)
function SummonerDrainLife_PvP(Energy, Damage)
	local AddHP = 50 + Energy / 650 + (5 * Damage / 100)
	
	return AddHP
end

-- SkillID: 214, Drain Life - MvP - (Summoner, Bloody Summoner, Dimension Master)
function SummonerDrainLife_Monster(Energy, MonsterLevel)
	local AddHP = 200 + (Energy / 650) + (MonsterLevel / 2.5)
	
	return AddHP
end

-- SkillID: 215, Chain Lighting - (Summoner, Bloody Summoner, Dimension Master)
function ChainLightningCalc(InDamage, TargetNumber)
	local DamagePercent = 0
	
	if(TargetNumber == 1) then
		DamagePercent = 100
	elseif(TargetNumber == 2) then
		DamagePercent = 90
	elseif(TargetNumber == 3) then
		DamagePercent = 80
	else
		DamagePercent = 0
	end
		
	local OutDamage = (InDamage * DamagePercent / 65)
	
	return OutDamage
end

-- SkillID: 217, Damage Reflection - (Summoner, Bloody Summoner, Dimension Master)
function SummonerDamageReflect(Energy)
	local Reflect = 20
	local Time = 180
	
	if (Reflect > 20) then
		Reflect = 20
	end
	
	return Reflect, Time
end

-- SkillID: 218, Berserker - the life it costs to hold the buff up
function SummonerBerserkerDecreaseLife(Strength, Dexterity, Vitality, Energy, MaxLife, DecMultiplier)
	local DecLife = (Dexterity / 3) * DecMultiplier

	if ((MaxLife - DecLife) < 50) then
		DecLife = MaxLife - 50
	end

	if (DecLife < 0) then
		DecLife = 0
	end

	return DecLife
end

-- SkillID: 289, Darkness - the life it costs to hold the buff up
function SummonerDarknessDecreaseLife(Strength, Dexterity, Vitality, Energy, MaxLife, DecMultiplier)
	local DecLife = (Dexterity / 3) * DecMultiplier

	if ((MaxLife - DecLife) < 50) then
		DecLife = MaxLife - 50
	end

	if (DecLife < 0) then
		DecLife = 0
	end

	return DecLife
end

-- SkillID: 288, Death Scythe
function DeadScythe_Summoner(InDamage, TargetClass, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 1.02
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 1.04
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * 1.06
	elseif (BarrageCount == 4) then
		OutDamage = InDamage * 1.08
	end

	return OutDamage
end

-- SkillID: 219, Sleep - MvP - (Summoner, Bloody Summoner, Dimension Master)
function Sleep_Monster(Energy, Curse, MonsterLevel)
	local SkillSuccessRate = 40 + Energy / 6500
	local SkillTime = 20 - MonsterLevel / 20
	
	return SkillSuccessRate, SkillTime
end

-- SkillID: 219, Sleep - PvP - (Summoner, Bloody Summoner, Dimension Master)
function Sleep_PvP(Energy, Curse, PlayerLevel, TargetLevel)
	local SkillSuccessRate = 1 + (Energy / 6400)
	local SkillTime = (PlayerLevel - TargetLevel) / 100 + 4
	
	return SkillSuccessRate, SkillTime
end

-- SkillID: 223, Explosion - Damage over time - (Summoner, Bloody Summoner, Dimension Master)
function ExplosionDotDamage(Damage)
	local DotDamage = Damage * 10 / 100
	local Time = 5
	
	return DotDamage, Time
end

-- SkillID: 224, Requiem - Damage over time - (Summoner, Bloody Summoner, Dimension Master)
function RequiemDotDamage(Damage)
	local DotDamage = Damage * 10 / 100
	local Time = 5
	
	return DotDamage, Time
end

-- SkillID: 225, Pollution
function SummonerPollutionCalc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage
	
	return OutDamage
end

-- SkillID: 230, Lightning Shock - (Summoner, Bloody Summoner, Dimension Master)
function SummonerLightningShock(InDamage, Energy)
	local OutDamage = InDamage * 1.8
	
	return OutDamage
end

-- SkillID: xxx, Fire Beast - (Summoner)
function SummonerFireBeastCalcDamage(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 2.0
end

-- SkillID: xxx, Aqua Beast - (Summoner)
function SummonerAquaBeastCalcDamage(InDamage, Energy)
	local OutDamage = InDamage
	
	return OutDamage * 2.0
end

-- SkillID: 260, Killing Blow - (Rage Fighter, Fist Master)
function RageFighterKillingBlow(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 220.0)
	
	return OutDamage
end

-- SkillID: 261, Beast Uppercut - (Rage Fighter, Fist Master)
function RageFighterBeastUppercut(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 210.0)
	
	return OutDamage
end

-- SkillID: 270, Phoenix Shot - (Rage Fighter, Fist Master)
function RageFighterPhoenixShot(InDamage, Dexterity, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 205.0)
 
	return OutDamage
end

-- SkillID: 262, Chain Drive
function RageFighterChainDrive(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 160.0)
	
	return OutDamage
end

-- SkillID: 263, Dark Side
function RageFighterDarkSideIncDamage(InDamage, Dexterity, Energy)
    local OutDamage = (Dexterity / 280 + InDamage + Energy / 327) * (Dexterity / 280 + Energy / 327 + 200) / 300.0
 
 return OutDamage
end

-- SkillID: 264, Dragon Roar - (Rage Fighter, Fist Master)
function RageFighterDragonRoar(InDamage, Energy)
local OutDamage = (InDamage + Energy / 327) * (Energy / 327 + 200) / 305.0
	
	return OutDamage
end

-- SkillID: 739, Dark Phoenix Shot - (Rage Fighter, Fist Master)
function FighterDarkPhoenixShotCalcDamage(InDamage, Dexterity, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 140.0)
 
	return OutDamage
end

-- SkillID: 282, Spirit Hook - (Fist Master)
function RageFighterSpiritHook(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 300.0)
	
	return OutDamage
end	

-- SkillID: 265, Dragon Slasher - (Rage Fighter, Fist Master)
function RageFighterDragonSlasher(InDamage, Energy, TargetType)
	local OutDamage = 0
	
	if (TargetType == 1) then -- Player
		local OutDamage = ((InDamage * 0.6) * ((Energy / 285 + 200) / 270.0))
	else -- Monster
		local OutDamage = ((InDamage * 0.6) * ((Energy / 285 + 200) / 270.0))
	end
	
	return OutDamage
end

-- SkillID: 265, 564, 566 - Dragon Slasher - SD Reduction - (Rage Fighter, Fist Master)
function DragonSlasher_DecreaseVictimSD(SkillID, Strength, Energy)
	local SuccessRate = 0
	local DecreasePercent = 0
	
	SuccessRate = Energy / 100 + 10
	DecreasePercent = 10
	
	if (SuccessRate > 100) then
		SuccessRate = 100
	end
	
	if (DecreasePercent > 100) then
		DecreasePercent = 100
	end
	
	return SuccessRate, DecreasePercent
end

-- SkillID: 266, Ignore Defense - (Rage Fighter, Fist Master)
function FighterIgnoreEnemyDefCalcEffect(Energy)
	local SkillEffect = 4
	local SkillTime = Energy / 1000 + 60
	
	if (SkillEffect > 4) then
		SkillEffect = 4
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 267, Increase Health - Stamina Increase - (Rage Fighter, Fist Master)
function FighterIncLifeCalcEffect(Energy)
	local SkillEffect = 666 + Energy / 5
	local SkillTime = Energy / 1000 + 75
	
	return SkillEffect, SkillTime
end

-- SkillID: 268, Increase Block - (Rage Fighter, Fist Master)
function FighterIncDefRateCalcEffect(Energy)
	local SkillEffect = (Energy / 1000) + 10.0;
	local SkillTime = Energy / 1000 + 60
	
	if (SkillEffect > 20) then
		SkillEffect = 20
	end
	
	return SkillEffect, SkillTime
end


-- SkillID: 269, Charge - (Rage Fighter, Fist Master)
function RageFighterCharge(InDamage, Vitality)
	local OutDamage = InDamage * (Vitality / 327 + 200) / 100.0
	
	return OutDamage
end	

-- SkillID: 18, Defense - (Shields Skill)
function ShieldSkill_DecreaseVictimDamage(InDamage)
 local OutDamage = InDamage / 1.15
 
 return OutDamage
end

-- SkillID: 76, Plasma Storm - (Fenrir Pets)
function FenrirSkillCalc(InDamage, PlayerLevel, PlayerMasterLevel)
	local DamageInc = PlayerLevel - 300 + PlayerMasterLevel
	
	if (DamageInc < 0) then
		DamageInc = 0
	end
	
	DamageInc = DamageInc / 7
	
	local OutDamage = ( InDamage * ( DamageInc + 200 ) ) / 100;
	
	return OutDamage
end

-- SkillID: 271, Spin Step - (Grow Lancer, Mirage Lancer)
function GrowLancerSpinStep(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = InDamage * (Dexterity / 327 + 260) / 460.0
	local ExplosionDamage = InDamage * 0.3

	return OutDamage, ExplosionDamage
end

-- SkillID: 276, Harsh Strike - (Grow Lancer, Mirage Lancer)-- SkillID: 276, Harsh Strike - (Grow Lancer, Mirage Lancer)
function GrowLancerHarshStrike(InDamage, Strength, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.65
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.65
	end

return OutDamage
end


-- SkillID: 274, Magic Pin - (Grow Lancer, Mirage Lancer)
function GrowLancerMagicPin(InDamage, Dexterity, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 450
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 450
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 450
	end

	return OutDamage
end

-- SkillID: 279, Breche - (Grow Lancer, Mirage Lancer)
function GrowLancerBreche(InDamage, Strength, SkillTreeBonus)
	local OutDamage = InDamage * 0.80

	return OutDamage
end

-- SkillID: 277, Shining Peak - (Grow Lancer, Mirage Lancer)
function GrowLancerShiningPeak(InDamage, Strength, Dexterity, SkillTreeBonus_Retailation, SkillTreeBonus_Rage)
	local OutDamage = InDamage * (((Strength / 327 + 200 + SkillTreeBonus_Retailation) + (Dexterity / 327 + 200 + SkillTreeBonus_Rage)) * 0.8) / 580.0
	OutDamage = OutDamage / 3


	return OutDamage
end

-- SkillID: 273, Obsidian - (Grow Lancer, Mirage Lancer)
function GrowLancerObsidian(Index, TargetIndex, TargetClass, Strength, Dexterity, Energy)
	local SkillEffect = Strength / 20
	local SkillTime = 240

	return SkillEffect, SkillTime
end

-- SkillID: 2036, Oversting
function GrowLancerOversting(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Dexterity / 327 + 200 + SkillTreeBonus) / 300.0
	
	return OutDamage			   
end

-- SkillID: 2085, Wild Breath
function GrowLancerWildBreath(InDamage, Strength, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Strength / 327 + 200 + SkillTreeBonus) / 330.0
	
	return OutDamage
end

-- SkillID: X, Bastion - (BuffEffectManager.xml -> Index: 238)
function BastionBuffCalcSuccessAndMinSD(CharacterLevel)
	local SuccessRate = 50
	local MinShieldPercent = 20

	if (SuccessRate > 100) then
		SuccessRate = 100
	end

	return SuccessRate, MinShieldPercent
end

-- SkillID: X, Hemorrhage - (IGC_BuffEffectManager.xml -> Index: 239)
function BleedingBuffCalcSuccessAndTime(CharacterLevel)
	local SuccessRate = 3
	local Duration = 10
	
	if (SuccessRate > 3) then
		SuccessRate = 3
	end
	
	return SuccessRate, Duration
end

-- SkillID: X, Paralysis - (IGC_BuffEffectManager.xml -> Index: 240)
function ParalyzingBuffCalcSuccess(CharacterLevel)
	local SuccessRate = 3
	
	if (SuccessRate > 3) then
		SuccessRate = 3
	end
	
	return SuccessRate
end

-- SkillID: X, Bondage - (IGC_BuffEffectManager.xml -> Index: 241)
function BindingBuffCalcSuccess(CharacterLevel)
	local SuccessRate = 20
	
	if (SuccessRate > 20) then
		SuccessRate = 20
	end
	
	return SuccessRate
end

-- SkillID: X, Blindness - (IGC_BuffEffectManager.xml -> Index: 242)
function BlindingBuffCalcSuccessAndTime(CharacterLevel)
	local SuccessRate = 3
	local Duration = 5
	
	if (SuccessRate > 3) then
		SuccessRate = 3
	end
	
	return SuccessRate, Duration
end

-- SkillID: 283, Magic Arrow - (Rune Wizard, Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function RuneWizardMagicArrowCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 770

	return OutDamage
end

-- SkillID: 284, Plasma Ball - (Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function RuneWizardPlasmaBallCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage * 0.70
	
	return OutDamage
end

-- SkillID: 285, Lightning Storm - (Grand Rune Master, Grand Rune Wizard)
function RuneWizardLightningStormCalcDamage(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 690

	return OutDamage
end

-- SkillID: 240, Magic Shot
function RuneWizardMagicShot(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 850
	
	return OutDamage
end

-- SkillID: 2101, Runic Spear
function RuneWizardRunicSpear(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 730
	
	return OutDamage
end

-- SkillID: 2102, Runic Phrase
function RuneWizardRunePhrase(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 690
	
	return OutDamage
end

-- SkillID: 286, Burst - (Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function RuneWizardBurstCalc(Energy)
	local SkillEffect1 = 100
	local SkillEffect2 = 10
	local SkillTime = 180
	
	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 287, Haste - (Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function RuneWizardHasteCalc(Energy)
	local SkillEffect1 = 10
	local SkillEffect2 = 10
	local SkillTime = Energy / 100 + 30
	
	return SkillEffect1, SkillEffect2, SkillTime
end		

-- SkillID: 293, Bat Flock - (Damage) - (Slayer, Royal Slayer, Master Slayer)
function SlayerBatFlockCalc(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * ((Dexterity / 327 + 200) / 280.0)
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: Bat Flock DOT, value of DOT is calculated using formula 9 in CalcCharacter.ini::Character from FormulaData.xml
-- Use below function to manipulate the output damage value
function BatFlockDotDamage(InDamage, DOT, Strength, Dexterity, Vitality, Energy, TargetType, TargetClass)
	local OutDamage = 0
	
	if (TargetType == TARGET_TYPE_PLAYER) then
		OutDamage = DOT
	elseif (TargetType == TARGET_TYPE_MONSTER) then
		OutDamage = DOT
	end
	
	return OutDamage
end

-- SkillID: 294, Pierce Attack - (Slayer, Royal Slayer, Master Slayer)
function SlayerPierceAttackCalc(InDamage, Strength, Dexterity)
	local OutDamage = ((InDamage * 1) * ((Dexterity / 327 + 200) / 240.0))
	return OutDamage * 0.32
end

-- SkillID: 292, Sword Inertia - (Slayer, Royal Slayer, Master Slayer)
function SlayerSwordInertiaCalc(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * (Dexterity / 327 + 100) / 270
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: 297, Demolish - (Slayer, Royal Slayer, Master Slayer)
function SlayerDemolishCalc(Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 1
	local SkillTime = 60
	SkillEffect = SkillEffect
	
	return SkillEffect, SkillTime
end												   

-- SkillID: 2001, Dark Plasma
function GunCrusherDarkPlasmaCalc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 195

	return OutDamage
end

-- SkillID: 2002, Ice Break
function GunCrusherIceBreakCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 120
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 120
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * ((Energy / 320) + (Dexterity / 280) + 120) / 120
	end
	
	return OutDamage
end

-- SkillID: 2004, Death Fire
function GunCrusherDeathFireCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 130
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 130
	end
	
	return OutDamage
end
-- SkillID: 2003, Ice Blast Ruud
function GunCrusherIceBlastCalc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 110
	
	return OutDamage
end

-- SkillID: 2005, Bursting Flare
function GunCrusherBurstingFlareCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, IsShockwave)
	local OutDamage = 0

    if (IsShockwave == 1) then
        OutDamage = (InDamage * 0.83) * ((Energy / 320) + (Dexterity / 280) + 120) / 100
        return OutDamage
    end

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 100
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.81) * ((Energy / 320) + (Dexterity / 280) + 120) / 100
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 0.82) * ((Energy / 320) + (Dexterity / 280) + 120) / 100
	end
	
	return OutDamage
end

-- SkillID: 2006, Death Ice
function GunCrusherDeathIceCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 130
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 130
	end
	
	return OutDamage
end

-- SkillID: 240, Magic Shot
function LightWizardMagicShot(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 140
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 140
	end

	return OutDamage
end

-- SkillID: 241, Shining Bird
function LightWizardShiningBirdCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 200

	return OutDamage
end

-- SkillID: 242, Dragon Violent
function LightWizardDragonViolentCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 190
        
        
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 190
	end

	return OutDamage
end

-- SkillID: 243, Spear Storm
function LightWizardSpearStormCalc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 112
    --  OutDamage = (daño * 1 ) * ( ( 655 ) + 200 ) / 100
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 112
	end

	return OutDamage
end

-- SkillID: 244, Reflection Barrier
function LightWizardReflectionBarrierCalc(Level, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local ReflectProbability = 10
	local ReflectShockDmgPercentage = 10
	local Duration = 300
	return ReflectProbability, ReflectShockDmgPercentage, Duration
end

-- SkillID: 240, Magic Shot
function LemuriaMageMagicShot(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

    if (BarrageCount == 1) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 150
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 150
	end

	return OutDamage
end

-- SkillID: 245, Marvel Burst
function LemuriaMageMarvelBurst(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 130

	return OutDamage
end

-- SkillID: 246, Unleash Marvel
function LemuriaMageUnleashMarvel(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 110

	return OutDamage
end

-- SkillID: 247, Ultimate Force
function LemuriaMageUltimateForce(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 100
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 327)) / 100
	end

	return OutDamage
end

-- SkillID: 2007, Beginner Care
function LemuriaMageHeal(TargetClass, Index, TargetIndex, Energy)
	local SkillEffect = 0

	if (Index ~= TargetIndex) then
		if (TargetClass == CLASS_WIZARD) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_KNIGHT) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_ELF) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_GLADIATOR) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_DARKLORD) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_SUMMONER) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_RAGEFIGHTER) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_GROWLANCER) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_RUNEWIZARD) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_SLAYER) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_GUNCRUSHER) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_LIGHTWIZARD) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_LEMURIAMAGE) then
			SkillEffect = Energy / 10 + 50
        elseif (TargetClass == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_ALCHEMIST) then
			SkillEffect = Energy / 10 + 50
		elseif (TargetClass == CLASS_CRUSADER) then
			SkillEffect = Energy / 10 + 50
		end
	elseif (Index == TargetIndex) then
		SkillEffect = Energy / 10 + 50
	end

	return SkillEffect
end

-- SkillID: 2008, Beginner Shield Recovery
function LemuriaMageShieldRecovery(Energy, PlayerLevel)
	local SkillEffect = (Energy * 2.1) + PlayerLevel

	return SkillEffect
end

-- SkillID: 2009, Beginner Basic Defense Improvement
function LemuriaMageDefense(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 50
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 50
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 50
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 50
	end

	return SkillEffect, SkillTime
end

-- SkillID: 2010, Beginner Attack Power Improvement
function LemuriaMageAttack(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 15
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 15
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 15
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 15
	end

	return SkillEffect, SkillTime
end

-- SkillID: 2011, Beginner Bless
function LemuriaMageBless(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect = Energy / 20

	return SkillEffect
end

-- SkillID: 2021: Fixed Fire
function GunCrusherFixedFireCalc(Strength, Dexterity, Vitality, Energy)
	local SkillAddAttackSpeed = Energy / 50
	return SkillAddAttackSpeed
end

-- SkillID: 2022, Bond
function BondAttack_TickDmg_Monster(Level, MasterLevel, Strength, Dexterity, Vitality, Energy, MagicDamageMin, MagicDamageMax)
	local SkillEffect = MagicDamageMax / 4
	local Duration = 3

	return SkillEffect, Duration
end

-- SkillID: 2022, Bond - Bonus for Light Wizard and Lemuria Mage
function BondAttack_Active(InDamage, Class, Level, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage * 130 / 100

	return OutDamage
end

-- SkillID: 2022, Bond - Bonus for other class party members
function BondAttack_PartyMember(InDamage, Class, Level, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage * 130 / 100

	return OutDamage
end

-- SkillID: 2023, Raining Arrow
function ElfRainingArrow(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage

	if (BarrageCount == 1) then
        OutDamage = InDamage * 0.70
    elseif (BarrageCount == 2) then
        OutDamage = InDamage * 0.70
    elseif (BarrageCount == 3) then
        OutDamage = InDamage * 0.70
    end

	return OutDamage
end

-- SkillID: 2025, Holy Bolt
function ElfHolyBolt(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage

	if (BarrageCount == 1) then
        OutDamage = InDamage
    elseif (BarrageCount == 2) then
        OutDamage = InDamage
    elseif (BarrageCount == 3) then
        OutDamage = InDamage
    end

	return OutDamage
end


-- SkillID: 2028, Charge Slash
function IllusionKnightChargeSlash(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 290;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 290;
	end

	return OutDamage
end

-- SkillID: 2029, Wind Glaive
function IllusionKnightWindGlaive(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 270;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 270;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 270;
	end

	return OutDamage
end

-- SkillID: 2030, Blade Storm
function IllusionKnightBladeStorm(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 250;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 250;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 250;
	end

	return OutDamage
end

-- SkillID: 2031, Illusion Avatar, formula controls base Life and Damage before mastery improvements
function IllusionKnightAvatarCalc(Strength, Dexterity, Vitality, Energy, InDamageMin, InDamageMax, PlayerLevel, PlayerMasterLevel, PlayerMaxLife)
	local PlayerTotalLevel = PlayerLevel + PlayerMasterLevel
	local OutDamageMin = InDamageMin * 0.6
	local OutDamageMax = InDamageMax * 0.8
	local OutLife = (PlayerTotalLevel / 200) * PlayerMaxLife
	
	return OutDamageMin, OutDamageMax, OutLife
end

-- SkillID: 240, Magic Shot
function AlchemistMagicShot(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	 if (BarrageCount == 1) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 150
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 150
	end
	
	return OutDamage
end

-- SkillID: 2091, Alchemy: Angel Homunculus
function AlchemistAngelHomunculus(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 120

	return OutDamage
end

-- SkillID: 2092, Alchemy: Ignition Bomber
function AlchemistIgnitionBomber(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 110

	return OutDamage
end

-- SkillID: 2093, Alchemy: Countless Weapon
function AlchemistCountlessWeapon(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 80

	return OutDamage
end

-- SkillID: 2105, Divine Fall
function CrusaderDivineFall(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.09

	return OutDamage
end

-- SkillID: 2106, Holly Sweep
function CrusaderHollySweep(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.203

	return OutDamage
end

-- SkillID: 2107, Sacred Impact
function CrusaderSacredImpact(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.15

	return OutDamage
end