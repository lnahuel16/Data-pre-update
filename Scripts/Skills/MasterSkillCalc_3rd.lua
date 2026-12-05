-- // ============================================================
-- // == INTERNATIONAL GAMING CENTER NETWORK
-- // == www.igcn.mu
-- // == (C) 2010-2024 IGC-Network (R)
-- // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- // == File is a part of IGCN Group MuOnline Server files.
-- // ============================================================

-- MasterSkillCalc Control Script, Lua v5.3
-- Skill Tree Skill Configuration (Result, Time) - Can be modified to adjust for own needs

-- SkillID refers to Index of skill in \Data\Skills\SkillList.xml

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

-- SkillID: 378, 483, Flame Strengthener
function FlameCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 379, 480, Lightning Strengthener
function LightningCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 381, 486, Inferno Strengthener
function InfernoCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 382, 484, Blast Strengthener
function BlastCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 384, Poison Strengthener
function PoisonCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 387, Decay Strengthener
function DecayCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 388, Hell Fire Strengthener
function HellFireCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 389, 489, Ice Strengthener
function IceCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 390, Meteor Strengthener
function MeteorCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 391, Ice Storm Strengthener
function IceStormCalc_Master(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = InDamage
 
 return OutDamage
end

-- SkillID: 385, 487, Evil Spirit Strengthener
function EvilSpirit_MasterLevel1_Calc(Class, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = 0
 
 	if (Class == CLASS_WIZARD) then
		OutDamage = InDamage * 1.15
	elseif (Class == CLASS_GLADIATOR) then
		OutDamage = InDamage * 0.8
	elseif (Class == CLASS_RUNEWIZARD) then
		OutDamage = InDamage * 1.1
	end
 
 return OutDamage
end

-- SkillID: 392, Nova Strengthener - (Grand Master)
function NovaSkillCalc_Master_Wizard(InDamage, Energy)
 local OutDamage = InDamage * 14
 
 return OutDamage
end

-- SkillID: 403, Soul Barrier Strengthener - (Grand Master)
function WizardMagicDefense_Level1(Index, TargetIndex, Dexterity, Energy)
	local SkillEffect = 3 + Dexterity / 1640
	local SkillTime = Energy / 1000 + 80
	
	if (Index == TargetIndex and SkillEffect > 13) then -- casting spell on yourself
		SkillEffect = 13
	elseif (Index ~= TargetIndex and SkillEffect > 13) then -- casting spell on others
		SkillEffect = 13
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 404, Soul Barrier Proficiency - (Grand Master)
function WizardMagicDefense_Level2(Index, TargetIndex, Dexterity, Energy)
	local SkillEffect = 3 + Dexterity / 1640
	local SkillTime = Energy / 1000 + 80
	
	if (Index == TargetIndex and SkillEffect > 13) then -- casting spell on yourself
		SkillEffect = 13
	elseif (Index ~= TargetIndex and SkillEffect > 13) then -- casting spell on others
		SkillEffect = 13
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 406, Soul Barrier Mastery (Grand Master)
function WizardMagicDefense_Level3(Index, TargetIndex, Dexterity, Energy)
	local SkillEffect = 11 + Dexterity / 1640
	local SkillTime = Energy / 1000 + 80
	
	if (Index == TargetIndex and SkillEffect > 13) then -- casting spell on yourself
		SkillEffect = 13
	elseif (Index ~= TargetIndex and SkillEffect > 13) then -- casting spell on others
		SkillEffect = 13
	end
	
	return SkillEffect, SkillTime
end


-- SkillID: 330, Twisting Slash Strengthener - (Blade Master)
function TwistingSlashCalc_Master_Knight(InDamage, Energy)
	OutDamage = (InDamage * 1) * ( 200 + (Energy / 327 + 200)) / 650;
	
	return OutDamage
end

-- SkillID: 326, Cyclone Strengthener - (Blade Master)
function CycloneCalc_Master_Knight(InDamage, Energy)
	OutDamage = InDamage * 0.4
	
	return OutDamage
end

-- SkillID: 327, Slash Strengthener - (Blade Master)
function SlashCalc_Master_Knight(InDamage, Energy)
	OutDamage = InDamage * 0.4
	
	return OutDamage
end

-- SkillID: 328, Falling Slash Strengthener - (Blade Master)
function FallingSlashCalc_Master_Knight(InDamage, Energy)
	OutDamage = InDamage * 0.4
	
	return OutDamage
end

-- SkillID: 329, Lunge Strengthener - (Blade Master)
function LungeCalc_Master_Knight(Class, InDamage, Energy)
	local OutDamage = 0

	if (Class == CLASS_KNIGHT) then
		OutDamage = (InDamage * ( 200 + ( Energy / 200 ) ) ) / 530;
	elseif (Class == CLASS_GROWLANCER) then
		OutDamage = (InDamage * ( 200 + ( Energy / 200 ) ) ) / 530;
	end

	return OutDamage
end

-- SkillID: 331, 812, Anger Blow Strengthener
function AngerBlow_Master_Level1(Class, SkillId, InDamage, Strength, Dexterity, Vitality, Energy)
 local OutDamage = 0
 
 	if (Class == CLASS_KNIGHT and SkillId == 812) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 130)
	elseif (Class == CLASS_SLAYER and SkillId == 331) then
		OutDamage = ((InDamage * 1.15) * (Energy / 230 + 200) / 100)
	end
 
 return OutDamage
end

-- SkillID: 331, Rageful Blow Strengthener - (Blade Master)
function RagefulBlow_Master_Knight(InDamage, Energy)
 local OutDamage = ((InDamage * 1.05) * (Energy / 150 + 200) / 100)
 
 return OutDamage
end


-- SkillID: 336, Death Stab - (Blade Master)
function DeathStab_MasterLevel1_Knight(InDamage, Energy)
	OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 170)
	
	return OutDamage
end

-- SkillID: 339, Death Stab Proficiency - (Blade Master)
function DeathStab_MasterLevel2_Knight(InDamage, Energy)
	OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 175)
	
	return OutDamage
end

-- SkillID: 337, Strike of Destruction - (Blade Master)
function StrikeOfDestructionCalc_MasterLevel1_Knight(InDamage, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 110)
	
	return OutDamage
end

-- SkillID: 344, Blood Storm - (Blade Master)
function BloodStormCalc_MasterLevel1_Knight(InDamage, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 150)
	
	return OutDamage
end

-- SkillID: 346, Blood Storm Strengthener 
function BloodStormCalc_MasterLevel2_Knight(InDamage, Energy)
	local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 140)
	
	return OutDamage
end

-- SkillID: 356, Swell Life Strengthener - (Blade Master)
function KnightSkillAddLife_Level1(Vitality, Energy, PartyBonus)
	local SkillEffect = 1 + Vitality / 5000
	local SkillTime = Energy / 1000 + 80
	
	return SkillEffect, SkillTime
end

-- SkillID: 360, Swell Life Proficiency - (Blade Master)
function KnightSkillAddLife_Level2(Vitality, Energy, PartyBonus)
	local SkillEffect = 1 + Vitality / 4500
	local SkillTime = Energy / 1000 + 100
	
	return SkillEffect, SkillTime
end

-- SkillID: 363, Swell Life Mastery - (Blade Master)
function KnightSkillAddLife_Level3(Vitality, Energy, PartyBonus)
	local SkillEffect = 1 + Vitality / 4000
	local SkillTime = Energy / 1000 + 160
	
	return SkillEffect, SkillTime
end

-- SkillID: 411, Multi-Shot Strengthener - (High Elf)
function MultiShotCalc_Master_Elf(InDamage, Dexterity, Energy)
 local OutDamage = InDamage * 0.75
 
 return OutDamage
end

-- SkillID: 413, Heal Strengthener - (High Elf)
function ElfHeal_Level1(TargetClass, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_ELF) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = Energy / 2 + 200
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = Energy / 2 + 200		
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = Energy / 2 + 200			
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = Energy / 5 + 200	
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = Energy / 5 + 200	
        elseif (TargetClass == CLASS_LIGHTWIZARD) then
			SkillEffect = Energy / 5 + 200	
        elseif (TargetClass == CLASS_LEMURIAMAGE) then
			SkillEffect = Energy / 5 + 200	
        elseif (TargetClass == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = Energy / 5 + 200
		elseif (TargetClass == CLASS_ALCHEMIST) then
            SkillEffect = Energy / 5 + 200
		elseif (TargetClass == CLASS_CRUSADER) then
			SkillEffect = Energy / 5 + 200
		end
	elseif (Index == TargetIndex) then
		SkillEffect = Energy / 4 + 200
	end
	
	return SkillEffect
end

-- SkillID: 414, Triple-Shot Strengthener - (High Elf)
function Elf_CalcTripleShot_Level1(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.55
 
 return OutDamage
end

-- SkillID: 418, Triple Shot Mastery - (High Elf)
function Elf_CalcTripleShot_Level2(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.65
 
 return OutDamage
end

-- SkillID: 416, Penetration Strengthener - (High Elf)
function PenetrationCalc_Master_Elf(InDamage, Energy)
	local OutDamage = ((InDamage * 1.3) *  (Energy / 327 + 200 )) / 100	
	
	return OutDamage
end

-- SkillID: 417, Defense Increase Strengthener - (High Elf)
function ElfDefense_Level1(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 20			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 22
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 20
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 20
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 20
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 20
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 423, Defense Increase Mastery - (High Elf)
function ElfDefense_Level2(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 18			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 18			
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 20
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 18
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 18
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 18
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 18
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 20
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 420, Attack Increase Strengthener - (High Elf)
function ElfAttack_Level1(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 21
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 18			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 18			
        elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 21	
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 18
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 18
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 18
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 18
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 422, Attack Increase Mastery - (High Elf)
function ElfAttack_Level2(Class, Index, TargetIndex, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 0
	local SkillTime = 180
	
	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 19
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 16			
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 16			
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 19	
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 16
        elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 16
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 16
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 16
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 18
	end
	
	return SkillEffect, SkillTime
end


-- SkillID: 424, Ice Arrow Strengthener - (High Elf)
function IceArrowCalc_Master_Elf(InDamage, Energy)
	local OutDamage = ((InDamage * ( 200 + ( Energy / 327 ) ) ) / 100)
	
	return OutDamage
end

-- SkillID: 427, Poison Arrow - (Damage over time) - (High Elf)
function PoisonArrow_MasterLevel1_DotDamage(InDamage)
 local DotDamage = (InDamage * 0.75) * 0.5
 local Time = 6
 local Rate = 100
 
 return DotDamage, Time, Rate
end

-- SkillID: 436, Poison Arrow Strengthener - (Damage over time) - (High Elf)
function PoisonArrow_MasterLevel2_DotDamage(InDamage, MasterEffect)
 local DotDamage = (InDamage + MasterEffect) * 0.5
 local Time = 12
 local Rate = 100
 
 return DotDamage, Time, Rate
end



-- SkillID: 429, Party Healing Strengthener - (High Elf)
function ElfPartyHealing(Strength, Dexterity, Vitality, Energy)
	local HP = Energy + 200
	
	return HP
end

-- SkillID: 430, Bless - (High ELf)
function ElfBless_Level1(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect = Energy / 50
	
	return SkillEffect
end

-- SkillID: 433, Bless Strengthener - (High Elf)
function ElfBless_Level2(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect = Energy / 30
	
	return SkillEffect
end

-- SkillID: 876, Holy Bolt Strengthener - (High Elf)
function ElfHolyBolt_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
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

-- SkillID: 344, Blood Storm - (Duel Master)
function BloodStormCalc_MasterLevel1_Gladiator(InDamage, Energy)
	local OutDamage = InDamage * (Energy / 10 + 200) / 1000
	
	return OutDamage
end

-- SkillID: 346, Blood Storm Strengthener - (Duel Master)
function BloodStormCalc_MasterLevel2_Gladiator(InDamage, Energy)
	local OutDamage = InDamage * (Energy / 10 + 200) / 1000
	
	return OutDamage
end

-- SkillID: 479, Cyclone Strengthener - (Duel Master)
function CycloneCalc_Master_Gladiator(InDamage, Energy)
	OutDamage = (InDamage * ( 200 + ( Energy / 10 ) ) ) / 300;
	
	return OutDamage
end

-- SkillID: 481, Twisting Slash Strengthener - (Duel Master)
function TwistingSlashCalc_Master_Gladiator(InDamage, Energy)
	OutDamage = (InDamage * 1) * ( 200 + (Energy / 327 + 200)) / 650;
	
	return OutDamage
end

-- SkillID: 482, Power Slash Strengthener - (Duel Master)
function PowerSlash_Master_Gladiator(InDamage, Energy)
	OutDamage = (InDamage * 1) * ( 200 + (Energy / 327 + 200)) / 550;
	
	return OutDamage
end


-- SkillID: 490, Fire Slash Strengthener - (Duel Master)
function FireSlash_MasterLevel1_Gladiator(InDamage, Strength, Energy, BarrageCount)
    local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 350
    
    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 350
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 350
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 350
    elseif (BarrageCount == 4) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 350
    end
    return OutDamage
end

-- SkillID: 492, Flame Strike Strengthener - (Duel Master)
function FlameStrike_MasterLevel1_Gladiator(InDamage, Energy)
	local OutDamage = InDamage * 1.2
	
	return OutDamage
end


-- SkillID: 493, Fire Slash Mastery - (Duel Master)
function FireSlash_MasterLevel2_Gladiator(InDamage, Strength, Energy, BarrageCount)
    local OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 290
    
    if (BarrageCount == 1) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 290
    elseif (BarrageCount == 2) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 290
    elseif (BarrageCount == 3) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 290
    elseif (BarrageCount == 4) then
        OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200)) / 290
    end
    return OutDamage
end

-- SkillID: 495, Earth Prison - (Duel Master)
function EarthPrison_Level1()
 local DebuffSuccessRate = 100
 local DebuffTime = 3
 
 return DebuffSuccessRate, DebuffTime
end

-- SkillID: 496, Gigantic Storm Strengthener - (Duel Master)
function GiganticStormCalc_Master_Gladiator(InDamage, Strength, Dexterity, Energy)
 local OutDamage = InDamage * 0.93
 
 return OutDamage
end


-- SkillID: 497, Earth Prison Strengthener - (Duel Master)
function EarthPrison_Level2()
 local DebuffSuccessRate = 100
 local DebuffTime = 4
 
 return DebuffSuccessRate, DebuffTime
end

-- SkillID: 508, Fire Burst Strengthener - (Lord Emperor)
function FireBurst_MasterLevel1_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.21
	
	return OutDamage
end

-- SkillID: 509, Force Wave Strengthener - (Lord Emperor)
function ForceWave_Master_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.19
	
	return OutDamage
end

-- SkillID: 511, Lord Dignity Strengthener - (Lord Emperor)
function LordDignity_Level1_Lord(Strength, Dexterity, Vitality, Energy, Command)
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

-- SkillID: 512, Earth-Shake Strengthener - (Lord Emperor)
function EarthShake_MasterLevel1_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.04
	
	return OutDamage
end

-- SkillID: 518, Fire Scream Strengthener - (Lord Emperor)
function FireScream_MasterLevel1_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.21
	 
	return OutDamage
end

-- SkillID: 520, Fire Scream Mastery - (Lord Emperor)
function FireScream_MasterLevel2_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.21
	
	return OutDamage
end

-- SkillID: 519, Electric Spark Strengthener - (Lord Emperor)
function ElectricSpark_Master_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 1.44
	
	return OutDamage
end

-- SkillID: 523, Chaotic Diseier Strengthener - (Lord Emperor)
function ChaoticDiseier_Master_Lord(InDamage, Strength, Dexterity, Vitality, Energy, Command)
	local OutDamage = InDamage * 0.58
	
	return OutDamage
end

-- SkillID: 911, Spirit Blast Strengthener
function LordSpiritBlast_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, Command, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.44
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.44
	end

	return OutDamage
end

-- SkillID: 454, Sleep Strengthener - MvP - (Dimension Master)
function Sleep_Monster_Level1(Energy, Curse, MonsterLevel)
	local SkillSuccessRate = 60 + Energy / 6500
	local SkillTime = 25 - MonsterLevel / 20
	
	return SkillSuccessRate, SkillTime
end

-- SkillID: 454, Sleep Strengthener - PvP - (Dimension Master)
function Sleep_PvP_Level1(Energy, Curse, PlayerLevel, TargetLevel)
	local SkillSuccessRate =  5 + (Energy / 6400)
	local SkillTime = (PlayerLevel - TargetLevel) / 100 + 8
	
	return SkillSuccessRate, SkillTime
end

-- SkillID: 455, Chain Lightning Strengthener - (Dimension Master)
function ChainLightning_Master_Summoner(InDamage, TargetNumber)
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
		
	local OutDamage = (InDamage * DamagePercent / 65) * 1
	
	return OutDamage
end

-- SkillID: 456, Lightning Shock - (Dimension Master)
function LightningShock_Master_Summoner(InDamage, Energy)
	local OutDamage = InDamage * 1.85
	
	return OutDamage
end

-- SkillID: 458, Drain Life Strengthener - MvP - (Dimension Master)
function SummonerDrainLife_Monster_Level1(Energy, MonsterLevel)
	local AddHP = (Energy / 90) + (MonsterLevel / 2.5)
	
	return AddHP
end

-- SkillID: 458, Drain Life Skill - PvP - (Dimension Master)
function SummonerDrainLife_PvP_Level1(Energy, Damage)
	local AddHP = Energy / 650 + (10 * Damage / 100)
	
	return AddHP
end

-- SkillID: 776, Pollution Strengthener
function Pollution_MasterLevel1_Summoner(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage
	
	return OutDamage
end

-- SkillID: 777, Pollution Strengthener
function Pollution_MasterLevel2_Summoner(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage
	
	return OutDamage
end

-- SkillID: 778, Pollution Mastery
function Pollution_MasterLevel3_Summoner(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage
	
	return OutDamage
end

-- SkillID: 554, Killing Blow Strengthener - (Fist Master)
function KillingBlow_Master(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 210.0)
 
	return OutDamage
end

-- SkillID: 555, Beast Uppercut Strengthener - (Fist Master)
function BeastUppercut_Master(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 200.0)
 
	return OutDamage
end

-- SkillID: 558, Chain Drive Mastery - (Fist Master)
function ChainDrive_Master(InDamage, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 150.0)
 
	return OutDamage
end

-- SkillID: 563, Dark Side Strengthener - (Fist Master)
function RageFighterDarkSideIncDamage_Master(InDamage, Dexterity, Energy)
	local OutDamage = (Dexterity / 280 + InDamage + Energy / 327) * (Dexterity / 280 + Energy / 327 + 200) / 375.0
 
	return OutDamage
end

-- SkillID: 560: Dragon Roar Mastery - (Fist Master)
function DragonRoar_Master(InDamage, Energy)
	local OutDamage = (InDamage + Energy / 327) * (Energy / 327 + 200) / 300.0
 
	return OutDamage
end

-- SkillID: 564, Dragon Slasher Strengthener - (Fist Master)
function DragonSlasher_Level1(InDamage, SkillBonus, Energy, TargetType)
	local OutDamage = 0
 
	if (TargetType == 1) then -- User
 		local OutDamage = ((InDamage * 0.6) * ((Energy / 285 + 200) / 250.0))
 	else -- Monster
 		local OutDamage = ((InDamage * 0.6) * ((Energy / 285 + 200) / 250.0))
 	end
 
	return OutDamage
end

-- SkillID: 565, Blood Howling - (Fist Master)
function BloodHowl_Level1(TargetHP)
 	local SkillEffect = 5000
 	local SkillSuccessRate = 15
 	local SkillTime = 10

 	return SkillEffect, SkillSuccessRate, SkillTime
end

-- SkillID: 567, Blood Howling Strengthener - (Fist Master)
function BloodHowl_Level2(TargetHP)
 	local SkillEffect = 7000
 	local SkillSuccessRate = 20
 	local SkillTime = 10

 	return SkillEffect, SkillSuccessRate, SkillTime
end

-- SkillID: 573, Stamina Increase Strengthener - (Fist Master)
function FighterIncLifeCalcEffect_Level1(Energy)
	local SkillEffect = 1166 + Energy / 3
	local SkillTime = Energy / 1000 + 75
	
	return SkillEffect, SkillTime
end

-- SkillID: 569, Def SuccessRate Increase PowUp - (Fist Master)
function FighterIncDefRateCalcEffect_Level1(Energy)
	local SkillEffect = (Energy - 80) / 10.0 + 10.0
	local SkillTime = Energy / 5 + 60
	
	if (SkillEffect > 25) then
		SkillEffect = 25
	end
	
	return SkillEffect, SkillTime
end

-- SkillID: 572, DefSuccessRate Increase Mastery - (Fist Master)
function FighterIncDefRateCalcEffect_Level2(Energy)
	local SkillEffect = (Energy / 1000) + 10.0;
	local SkillTime = Energy / 1000 + 60
	
	if (SkillEffect > 25) then
		SkillEffect = 25
	end
	return SkillEffect, SkillTime
end

-- SkillID: 744, Phoenix Shot Strengthener - (Fist Master)
function RageFighterPhoenixShot_Level1(InDamage, Dexterity, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 190.0)
 
	return OutDamage
end

-- SkillID: 745, Phoenix Shot Mastery - (Fist Master)
function RageFighterPhoenixShot_Level2(InDamage, Dexterity, Vitality)
	local OutDamage = ((InDamage * 1.0) * (Vitality / 327 + 200) / 190.0)

return OutDamage
end
	
-- SkillID: 631, 813, Rush
function RushCalc_Master(Class, SkillId, InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	if (Class == CLASS_KNIGHT and SkillId == 813) then
		OutDamage = InDamage * (Energy / 327 + 200) / 400
	elseif (Class == CLASS_SLAYER and SkillId == 631) then
		OutDamage = InDamage * (Energy / 327 + 200) / 400
	end
	
	return OutDamage
end

-- SkillID: 652, Evasion
function EvasionCalc_Master(NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local SkillEffect = 50
	local SkillTime = 7
	
	return SkillEffect, SkillTime
end

-- SkillID: 687, Spin Step PowUp - (Mirage Lancer)
function GrowLancerSpinStep_Level1(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = InDamage * (Dexterity / 327 + 260) / 450.0
	local ExplosionDamage = InDamage * 0.35

	return OutDamage, ExplosionDamage
end

-- SkillID: 690, Spin Step Mastery - (Mirage Lancer)
function GrowLancerSpinStep_Level2(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = InDamage * (Dexterity / 327 + 260) / 440.0
	local ExplosionDamage = InDamage * 0.35

	return OutDamage, ExplosionDamage
end


-- SkillID: 688, Harsh Strike PowUp - (Mirage Lancer)
function GrowLancerHarshStrike_Level1(InDamage, Strength, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.7
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.7
	end

	return OutDamage
end

-- SkillID: 691, Harsh Strike Mastery - (Mirage Lancer)
function GrowLancerHarshStrike_Level2(InDamage, Strength, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * 0.75
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * 0.75
	elseif(BarrageCount == 3) then
		OutDamage = InDamage * 0.75
	end

	return OutDamage
end

-- SkillID: 692, Magic Pin PowUp - (Mirage Lancer)
function GrowLancerMagicPin_Level1(InDamage, Dexterity, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 430
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 430
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 430
	end

	return OutDamage
end

-- SkillID: 695, Magic Pin Master - (Mirage Lancer)
function GrowLancerMagicPin_Level2(InDamage, Dexterity, SkillTreeBonus, BarrageCount)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 420
	elseif (BarrageCount == 2) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 420
	elseif (BarrageCount == 3) then
		OutDamage = InDamage * (Dexterity / 327 + 200) / 420
	end

	return OutDamage
end

-- SkillID: 696, Breche PowUp - (Mirage Lancer)
function GrowLancerBreche_Level1(InDamage, Strength, SkillTreeBonus)
	local OutDamage = InDamage * 0.7

	return OutDamage
end

-- SkillID: 698, Breche Mastery - (Mirage Lancer)
function GrowLancerBreche_Level2(InDamage, Strength, SkillTreeBonus)
	local OutDamage = InDamage * 0.8

	return OutDamage
end

-- SkillID: 688, Shining Peak PowUp - (Mirage Lancer)
function GrowLancerShiningPeak_Level1(InDamage, Strength, Dexterity, SkillTreeBonus_Retailation, SkillTreeBonus_Rage)
	local OutDamage = InDamage * (((Strength / 327 + 200 + SkillTreeBonus_Retailation) + (Dexterity / 327 + 200 + SkillTreeBonus_Rage)) * 0.8) / 420.0
	OutDamage = OutDamage / 3

	return OutDamage
end

-- SkillID: 693, Obsidian PowUp - (Mirage Lancer)
function GrowLancerObsidian_Level1(Index, TargetIndex, TargetClass, Strength, Dexterity, Energy)
	local SkillEffect = Strength / 19
	local SkillTime = 240

	return SkillEffect, SkillTime
end

-- SkillID: 894, Oversting
function GrowLancerOversting_Level1(InDamage, Dexterity, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Dexterity / 327 + 200 + SkillTreeBonus) / 280
	
	return OutDamage
end

-- SkillID: 896, Wild Breath
function GrowLancerWildBreath_Level1(InDamage, Strength, SkillTreeBonus)
	local OutDamage = (InDamage * 0.9) * (Strength / 327 + 200 + SkillTreeBonus) / 320
	
	return OutDamage
end

-- SkillID: 765, Burst Strengthener - (Grand Rune Master)
function RuneWizardBurstCalc_Level1(Energy)
	local SkillEffect1 = 100
	local SkillEffect2 = 10
	local SkillTime = Energy / 20 + 30
	
	return SkillEffect1, SkillEffect2, SkillTime
end



-- SkillID: 766, Burst Mastery - (Grand Rune Master)
function RuneWizardBurstCalc_Level2(Energy)
	local SkillEffect1 = 100
	local SkillEffect2 = 10
	local SkillTime = Energy / 20 + 30
	
	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 768, Haste Strengthener - (Grand Rune Master)
function RuneWizardHasteCalc_Level1(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect1 = Energy / 100
	local SkillEffect2 = Energy / 30
	local SkillTime = Energy / 20 + 30
	
	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 769, Haste Mastery - (Grand Rune Master)
function RuneWizardHasteCalc_Level2(Energy)
	local SkillEffect1 = 10
	local SkillEffect2 = 10
	local SkillTime = Energy / 20 + 30
	
	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 748, Magic Arrow Strengthener - (Grand Rune Master)
function RuneWizardMagicArrowCalcDamage_Level1(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 750

	return OutDamage
end

-- SkillID: 749, Magic Arrow Mastery - (Grand Rune Master)
function RuneWizardMagicArrowCalcDamage_Level2(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	
	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 740

	return OutDamage
end

-- SkillID: 750, Plasma Ball Strengthening - (Grand Rune Master)
function RuneWizardPlasmaBallCalcDamage_Level1(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage * 0.80
	
	return OutDamage
end

-- SkillID: 751, Plasma Ball Mastery - (Grand Rune Master)
function RuneWizardPlasmaBallCalcDamage_Level2(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = InDamage * 0.85
	
	return OutDamage
end

-- SkillID: 916, Runic Spear Strengthener - (Grand Rune Master)
function RuneWizardRunicSpear_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 710
	
	return OutDamage
end
 

-- SkillID: 380: Expansion of Wizardry Power Up - (Dark Wizard, Soul Master, Grand Master, Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function ExpansionWizardryCalc_Level1(Class, Energy, MagicDamageMax, SkillTreeValue)
	local SkillEffect1 = 0
	local SkillEffect2 = 0
	local SkillTime = 1800

	if (Class == CLASS_WIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
    elseif (Class == CLASS_RUNEWIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LIGHTWIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LEMURIAMAGE) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_ALCHEMIST) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	end

	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 383: Expansion of Wizardry Mastery - (Dark Wizard, Soul Master, Grand Master, Rune Spell Master, Grand Rune Master, Grand Rune Wizard)
function ExpansionWizardryCalc_Level2(Class, Energy, MagicDamageMax, SkillTreeValue)
    
	local SkillEffect1 = 0
	local SkillEffect2 = 0
	local SkillTime = 1800

	if (Class == CLASS_WIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 70.0 * SkillTreeValue
    elseif (Class == CLASS_RUNEWIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 70.0 * SkillTreeValue
	elseif (Class == CLASS_LIGHTWIZARD) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 70.0 * SkillTreeValue
	elseif (Class == CLASS_LEMURIAMAGE) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 70.0 * SkillTreeValue
	elseif (Class == CLASS_ALCHEMIST) then
		SkillEffect1 = Energy / 9 * 0.80
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	end

	return SkillEffect1, SkillEffect2, SkillTime
end

-- SkillID: 781, Bat Flock strengthener - (Damage) - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerBatFlock_MasterLevel1_Calc(InDamage, Strength, Dexterity)
	local OutDamage = ((InDamage * 1) * ((Dexterity / 327 + 200) / 270.0))
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: 782, Bat Flock Mastery - (Damage) - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerBatFlock_MasterLevel2_Calc(InDamage, Strength, Dexterity)
	local OutDamage = ((InDamage * 1) * ((Dexterity / 327 + 200) / 260.0))
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: 779, Sword Inertia Strengthener - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerSwordInertia_MasterLevel1_Calc(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * (Dexterity / 327 + 100) / 260
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: 780, Sword Inertia Mastery - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerSwordInertia_MasterLevel2_Calc(InDamage, Strength, Dexterity)
	local OutDamage = (InDamage * 1) * (Dexterity / 327 + 100) / 250
	OutDamage = OutDamage * 0.5
	
	return OutDamage
end

-- SkillID: 787, Demolish Strengthener - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerDemolish_MasterLevel1_Calc(Strength, Dexterity, Vitality, Energy, SkillTreeValue)
	local SkillEffect = 1
	local SkillTime = 60
	SkillEffect = SkillEffect + (SkillTreeValue * 0.1)
	
	return SkillEffect, SkillTime
end

-- SkillID: 788, Demolish Mastery - (Slayer, Royal Slayer, Master Slayer, Slaughterer)
function SlayerDemolish_MasterLevel2_Calc(Strength, Dexterity, Vitality, Energy, SkillTreeValue)
	local SkillEffect = 800
	local SkillTime = 60
	SkillEffect = SkillEffect + SkillTreeValue
	
	return SkillEffect, SkillTime
end			


-- SkillID: 802, Sword's Fury Mastery
function KnightSwordAngerCalc_MasterLevel2(Strength, Dexterity, Vitality, Energy, SkillTreeValue)
	local BaseAddRange = 1
	local SkillTime = -10
	
	local SkillAddRange = BaseAddRange + SkillTreeValue
	
	return SkillAddRange, SkillTime
end

-- SkillID: 803, Solid Protection Strengthener (1)
function KnightSolidProtection_MasterLevel1 (NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local AbsorbHP = 2.21
	local ConvertDamage = 2.21
	local IncAtkPower = 2.21
	local Duration = 180
	
	return AbsorbHP, IncAtkPower, ConvertDamage, Duration
end

-- SkillID: 804, Solid Protection Strengthener (2)
function KnightSolidProtection_MasterLevel2 (NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local AbsorbHP = 2.21
	local ConvertDamage = 2.21
	local IncAtkPower = 2.21
	local Duration = 180
	
	return AbsorbHP, IncAtkPower, ConvertDamage, Duration
end

-- SkillID: 806, Solid Protection Mastery
function KnightSolidProtection_MasterLevel3 (NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local AbsorbHP = 2.21
	local ConvertDamage = 2.21
	local IncAtkPower = 2.21
	local Duration = 180
	
	return AbsorbHP, IncAtkPower, ConvertDamage, Duration
end

-- SkillID: 807, Strike of Destruction strengthener - (Blade Master)
function StrikeOfDestructionCalc_MasterLevel1_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 200)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 200)
	end

	return OutDamage
end

-- SkillID: 809, Strike of Destruction Mastery - (Blade Master)
function StrikeOfDestructionCalc_MasterLevel2_Knight(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 180)
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 180)
	end

	return OutDamage
end

-- SkillID: 810, Strong Belief Strengthener
function KnightStrongBelief_MasterLevel1(NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy)
	local Duration = (NormalLevel + MasterLevel) / 4 + 20
	return Duration
end

-- SkillID: 811, Tornado Cutting Strengthener
function TorandoCuttingCalc_Level1(InDamage, Strength, Dexterity, Vitality, Energy)
	OutDamage = ((InDamage * 1.0) * (Energy / 327 + 200) / 230)
	
	return OutDamage
end

-- SkillID: 820, Dark Plasma strengthener - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDarkPlasma_Level1(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 170
	
	return OutDamage
end

-- SkillID: 821, Dark Plasma Proficiency - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDarkPlasma_Level2(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0
	OutDamage = InDamage * ((Energy / 320) + (Dexterity / 280) + 120) / 180
	
	return OutDamage
end

-- SkillID: 822, Dark Plasma Mastery - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDarkPlasma_Level3(InDamage, Strength, Dexterity, Vitality, Energy, SkillTreeValue)
	local OutDamage = 0
	OutDamage = InDamage * (((Energy / 320) + (Dexterity / 280) + 120) + SkillTreeValue) / 190

	return OutDamage
end

-- SkillID: 823, Ice Break strengthener - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherIceBreak_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0
	
if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 110
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 110
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * ((Energy / 320) + (Dexterity / 280) + 120) / 110
	end
	
	return OutDamage
end

-- SkillID: 824, Ice Break Mastery - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherIceBreak_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0
	
	if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 105
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 105
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * ((Energy / 320) + (Dexterity / 280) + 120) / 105
	end
	
	return OutDamage
end

-- SkillID: 825, Death Fire strengthener - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDeathFire_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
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

-- SkillID: 826, Death Fire Mastery - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDeathFire_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	end
	
	return OutDamage
end

-- SkillID: 828: Fixed Fire Strengthener
function GunCrusherFixedFire_MasterLevel1_Calc(Strength, Dexterity, Vitality, Energy)
	local SkillAddAttackSpeed = Dexterity / 50
	return SkillAddAttackSpeed
end

-- SkillID: 829: Fixed Fire Mastery
function GunCrusherFixedFire_MasterLevel2_Calc(Strength, Dexterity, Vitality, Energy)
	local SkillAddAttackSpeed = Dexterity / 50
	return SkillAddAttackSpeed
end

-- SkillID: 835, Death Ice strengthener - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDeathIce_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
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

-- SkillID: 836, Death Ice Mastery - (Master Gun Breaker, Heist Gun Crusher)
function GunCrusherDeathIce_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

if (BarrageCount == 1) then
		OutDamage = (InDamage * 0.8) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * 0.9) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * 1.0) * ((Energy / 320) + (Dexterity / 280) + 120) / 115
	end
	
	return OutDamage
end												


-- SkillID: 843, Shining Bird strengthener
function LightWizardShiningBird_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 190

	return OutDamage
end

-- SkillID: 844, Shining Bird Mastery
function LightWizardShiningBird_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

	OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 185

	return OutDamage
end

-- SkillID: 846, Dragon Violent strengthener
function LightWizardDragonViolent_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 180
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 180
	end

	return OutDamage
end

-- SkillID: 847, Dragon Violent Mastery
function LightWizardDragonViolent_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount, SkillTreeValue)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 175
	elseif (BarrageCount == 2) then
		OutDamage = ((InDamage * 1.0) * ((Energy / 627) + 200)) / 175
	end

	return OutDamage
end

-- SkillID: 861, Reflection Barrier strengthener
function LightWizardReflectionBarrier_MasterLevel1_Calc(Level, MasterLevel, Strength, Dexterity, Vitality, Energy, SkillTreeValue)
	local ReflectProbability = 10
	local ReflectShockDmgPercentage = 15 + SkillTreeValue
	local Duration = 300
	return ReflectProbability, ReflectShockDmgPercentage, Duration
end

-- SkillID: 862, Reflection Barrier Skills
function LightWizardReflectionBarrier_MasterLevel2_Calc(Level, MasterLevel, Strength, Dexterity, Vitality, Energy, SkillTreeValue, SkillTreeValue2)
	local ReflectProbability = 10
	local ReflectShockDmgPercentage = 15 + SkillTreeValue
	local Duration = 300 + SkillTreeValue2
	return ReflectProbability, ReflectShockDmgPercentage, Duration
end

-- SkillID: 863, Reflection Barrier Mastery
function LightWizardReflectionBarrier_MasterLevel3_Calc(Level, MasterLevel, Strength, Dexterity, Vitality, Energy, SkillTreeValue, SkillTreeValue2)
	local ReflectProbability = 10
	local ReflectShockDmgPercentage = 15 + SkillTreeValue
	local Duration = 300 + SkillTreeValue2
	return ReflectProbability, ReflectShockDmgPercentage, Duration
end

-- SkillID: 848, Marvel Burst strengthener
function LemuriaMageMarvelBurst_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 125

	return OutDamage
end

-- SkillID: 849, Marvel Burst Mastery
function LemuriaMageMarvelBurst_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 120

	return OutDamage
end

-- SkillID: 851, Beginner Defense Improvement strengthener
function LemuriaMageDefense_Level1(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 40
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 40
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 40
	end

	return SkillEffect, SkillTime
end

-- SkillID: 852, Beginner Defense Improvement Mastery
function LemuriaMageDefense_Level2(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 2 + Energy / 35
		elseif (Class == CLASS_ELF) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 2 + Energy / 35
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 2 + Energy / 30
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 2 + Energy / 30
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 2 + Energy / 30
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 2 + Energy / 30
	end

	return SkillEffect, SkillTime
end

-- SkillID: 853, Beginner Attack Power Improvement strengthener
function LemuriaMageAttack_Level1(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 13
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 13
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 12
        elseif (Class == CLASS_ILLUSIONKNIGHT) then
            SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 12
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 12
	end

	return SkillEffect, SkillTime
end

-- SkillID: 854, Beginner Attack Power Improvement Mastery
function LemuriaMageAttack_Level2(Class, Index, TargetIndex, Energy)
	local SkillEffect = 0
	local SkillTime = 180

	if (Index ~= TargetIndex) then
		if (Class == CLASS_WIZARD) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_KNIGHT) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_ELF) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_GLADIATOR) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_DARKLORD) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_SUMMONER) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_RAGEFIGHTER) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_GROWLANCER) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_RUNEWIZARD) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_SLAYER) then
			SkillEffect = 3 + Energy / 12
		elseif (Class == CLASS_GUNCRUSHER) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_LIGHTWIZARD) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_LEMURIAMAGE) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_ALCHEMIST) then
			SkillEffect = 3 + Energy / 10
		elseif (Class == CLASS_CRUSADER) then
			SkillEffect = 3 + Energy / 10
		end
	elseif (Index == TargetIndex) then
		SkillEffect = 3 + Energy / 10
	end

	return SkillEffect, SkillTime
end

-- SkillID: 855, Unleash Marvel strengthener
function LemuriaMageUnleashMarvel_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 100

	return OutDamage
end

-- SkillID: 856, Unleash Marvel Mastery
function LemuriaMageUnleashMarvel_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = InDamage * (140 + (Energy / 327)) / 95

	return OutDamage
end

-- SkillID: 857, Beginner Bless strengthener
function LemuriaMageBless_Level1(Index, TargetIndex, TargetClass, Energy)
	local SkillEffect = Energy / 15

	return SkillEffect
end

-- SkillID: 858, Intensive Care Strengthener
function LemuriaMageHeal_Level1(TargetClass, Index, TargetIndex, Energy)
	local SkillEffect = 0

	if (Index ~= TargetIndex) then
		if (TargetClass == CLASS_WIZARD) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_KNIGHT) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_ELF) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_GLADIATOR) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_DARKLORD) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_SUMMONER) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_RAGEFIGHTER) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_GROWLANCER) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_RUNEWIZARD) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_SLAYER) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_GUNCRUSHER) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_LIGHTWIZARD) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_LEMURIAMAGE) then
			SkillEffect = Energy / 10 + 5
        elseif (TargetClass == CLASS_ILLUSIONKNIGHT) then
			SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_ALCHEMIST) then
            SkillEffect = Energy / 10 + 5
		elseif (TargetClass == CLASS_CRUSADER) then
			SkillEffect = Energy / 10 + 5
		end
	elseif (Index == TargetIndex) then
		SkillEffect = Energy / 10 + 5
	end

	return SkillEffect
end

-- SkillID: 877, Charge Slash Strengthener
function IllusionKnightChargeSlash_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 280;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 280;
	end

	return OutDamage
end

-- SkillID: 878, Charge Slash Mastery
function IllusionKnightChargeSlash_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 260;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 260;
	end

	return OutDamage
end

-- SkillID: 879, Wind Glaive Strengthener
function IllusionKnightWindGlaive_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 260;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 260;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 260;
	end

	return OutDamage
end

-- SkillID: 880, Wind Glaive Mastery
function IllusionKnightWindGlaive_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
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

-- SkillID: 881, Blade Storm Strengthener
function IllusionKnightBladeStorm_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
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

-- SkillID: 882, Blade Storm Mastery
function IllusionKnightBladeStorm_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = 0

	if (BarrageCount == 1) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	elseif (BarrageCount == 2) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	elseif (BarrageCount == 3) then
		OutDamage = (InDamage * (200 + (Strength / 327 + 200) + (Dexterity / 327 + 200))) / 220;
	end

	return OutDamage
end

-- SkillID: 900, Angel Homunculus Strengthener
function AlchemistAngelHomunculus_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 115

	return OutDamage
end


-- SkillID: 901, Angel Homunculus Mastery
function AlchemistAngelHomunculus_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 110

	return OutDamage
end

-- SkillID: 903, Ignition Bomber Strengthener
function AlchemistIgnitionBomber_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 105

	return OutDamage
end

-- SkillID: 904, Ignition Bomber Mastery
function AlchemistIgnitionBomber_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy)
	local OutDamage = 0

	OutDamage = (InDamage * 1.0) * (140 + (Energy / 627)) / 100

	return OutDamage
end

-- SkillID: 919, Divine Fall Strengthener
function CrusaderDivineFall_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.101

	return OutDamage
end

-- SkillID: 920, Divine Fall Mastery
function CrusaderDivineFall_MasterLevel2_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.108

	return OutDamage
end

-- SkillID: 921, Holly Sweep Strengthener
function CrusaderHollySweep_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.213

	return OutDamage
end

-- SkillID: 923, Secred Impact Strengthener
function CrusaderSacredImpact_MasterLevel1_Calc(InDamage, Strength, Dexterity, Vitality, Energy, BarrageCount)
	local OutDamage = InDamage * 0.17

	return OutDamage
end