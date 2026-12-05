-- // ============================================================
-- // == INTERNATIONAL GAMING CENTER NETWORK
-- // == www.igcn.mu
-- // == (C) 2010-2025 IGC-Network (R)
-- // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-- // == File is a part of IGCN Group MuOnline Server files.
-- // ============================================================

-- CalcCharacter Control Script, Lua v5.3
-- Character Calculations Configuration - Can be modified to adjust for own needs
-- For more CalcCharacter options refer to \Data\CalcCharacter.ini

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

-- Character Damage - Fist Fighting - (Dark Wizard, Soul Master, Grand Master)
function WizardDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 12 -- Minimum Left Hand Damage 2490
	AttackDamageMinRight = Strength / 12 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 8 -- Maximum Left Hand Damage 3426
	AttackDamageMaxRight =Strength / 8 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Dark Knight, Blade Knight, Blade Master)
function KnightDamageCalc(Strength, Dexterity, Vitality, Energy, IsSpecialBuff)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	if (IsSpecialBuff == 1) then
		AttackDamageMinLeft = Strength / 18 -- Minimum Left Hand Damage
		AttackDamageMinRight = Strength / 18 -- Minimum Right Hand Damage
		AttackDamageMaxLeft = Strength / 12 -- Maximum Left Hand Damage
		AttackDamageMaxRight = Strength / 12 -- Maximum Right Hand Damage
	else
		AttackDamageMinLeft = Strength / 27 -- Minimum Left Hand Damage
		AttackDamageMinRight = Strength / 27 -- Minimum Right Hand Damage
		AttackDamageMaxLeft = Strength / 18 -- Maximum Left Hand Damage
		AttackDamageMaxRight = Strength / 18 -- Maximum Right Hand Damage
	end
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight

end

-- Character Damage without bow - Fist Fighting - (Fairy Elf, Muse Elf, Hight Elf)
function ElfWithoutBowDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = (Dexterity + Strength) / 7 -- Minimum Left Hand Damage
	AttackDamageMinRight = (Dexterity + Strength) / 7 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = (Dexterity + Strength) / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = (Dexterity + Strength) / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage with Bow - (Fairy Elf, Muse Elf, Hight Elf)
function ElfWithBowDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 14 + Dexterity / 7 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 14 + Dexterity / 7 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 8 + Dexterity / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 8 + Dexterity / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Magic Gladiator, Duel master)
function GladiatorDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 6 + Energy / 12 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 6 + Energy / 12 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 + Energy / 8 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 + Energy / 8 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Dark Lord, Lord Emperor)
function LordDamageCalc(Strength, Dexterity, Vitality, Energy, Command)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 21 + Energy / 28 + Command / 21 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 21 + Energy / 28 + Command / 21 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 18 + Energy / 20 + Command / 20 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 18 + Energy / 20 + Command / 20 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Summoner, Bloody Summoner, Dimension Master)
function SummonerDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = (Dexterity + Strength) / 20 -- Minimum Left Hand Damage
	AttackDamageMinRight = (Dexterity + Strength) / 20 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = (Dexterity + Strength) / 16 -- Maximum Left Hand Damage
	AttackDamageMaxRight = (Dexterity + Strength) / 16 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Rage Fighter, Fist Master)
function RageFighterDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 7 + Vitality / 15 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 7 + Vitality / 15 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 5 + Vitality / 12 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 5 + Vitality / 12 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Grow Lancer, Mirage Lancer)
function GrowLancerDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 + Dexterity / 10 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 + Dexterity / 10 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 + Dexterity / 6 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 + Dexterity / 6 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Rune Wizard)
function RuneWizardDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Slayer)
function SlayerDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = (Dexterity / 20) + (Strength / 9) -- Minimum Left Hand Damage
	AttackDamageMinRight = (Dexterity / 20) + (Strength / 9) -- Minimum Right Hand Damage
	AttackDamageMaxLeft = (Dexterity / 14) + (Strength / 5) -- Maximum Left Hand Damage
	AttackDamageMaxRight = (Dexterity / 14) + (Strength / 5) -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (GunCrusher)
function GunCrusherDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 5 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 5 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Light Wizard)
function LightWizardDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Lemuria Mage)
function LemuriaMageDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

-- Character Damage - Fist Fighting - (Illusion Knight)
function IllusionKnightDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Dexterity / 9 + Strength / 11 -- Minimum Left Hand Damage
	AttackDamageMinRight = Dexterity / 9 + Strength / 11 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Dexterity / 6 + Strength / 9 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Dexterity / 6 + Strength / 9 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

function AlchemistDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 8 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 8 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end

function CrusaderDamageCalc(Strength, Dexterity, Vitality, Energy)
	local AttackDamageMinLeft = 0
	local AttackDamageMaxLeft = 0
	local AttackDamageMinRight = 0
	local AttackDamageMaxRight = 0
	
	AttackDamageMinLeft = Strength / 6 -- Minimum Left Hand Damage
	AttackDamageMinRight = Strength / 6 -- Minimum Right Hand Damage
	AttackDamageMaxLeft = Strength / 4 -- Maximum Left Hand Damage
	AttackDamageMaxRight = Strength / 4 -- Maximum Right Hand Damage
	
	return AttackDamageMinLeft, AttackDamageMinRight, AttackDamageMaxLeft, AttackDamageMaxRight
end






-- Character Magic Damage - (Dark Wizard, Soul Master, Grand Master)
function WizardMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 10 -- Minimum Magic Damage 2880
	MagicDamageMax = Energy / 5 -- Maximum Magic Damage 2197
	
	return MagicDamageMin, MagicDamageMax
end

-- Character magic Damage - (Dark Knight, Blade Knight, Blade Master)
function KnightMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 16 -- Minimum Magic Damage
	MagicDamageMax = Energy / 12 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Fairy Elf, Muse Elf, High Elf)
function ElfMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 16 -- Minimum Magic Damage
	MagicDamageMax = Energy / 12 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Magic Gladiator, Duel Master)
function GladiatorMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Dark Lord, Lord Emperor)
function LordMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 2 -- Minimum Magic Damage
	MagicDamageMax = Energy / 1 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Summoner, Bloody Summoner, Dimension Master)
function SummonerMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	local CurseDamageMin = 0
	local CurseDamageMax = 0
	
	MagicDamageMin = Energy / 12 -- Minimum Magic Damage
	MagicDamageMax = Energy / 8 -- Maximum Magic Damage
	CurseDamageMin = Energy / 15 -- Minimum Curse Damage
	CurseDamageMax = Energy / 11 -- Minimum Curse Damage
	
	return MagicDamageMin, MagicDamageMax, CurseDamageMin, CurseDamageMax
end

-- Magic Damage is not used by Rage Fighter, refer to individual Rage Fighter skills formulas 
-- Character Magic Damage - (Rage Fighter, Fist Master)
function RageFighterMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Grow Lancer, Mirage Lancer)
function GrowLancerMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Rune Wizard, Rune Spell Master, Grand Rune Master)WizardDamageCalc
function RuneWizardMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Slayer, Royal Slayer, Master Slayer)
function SlayerMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Gun Crusher, Gun Breaker, Master Gun Breaker)
function GunCrusherMagicDamageCalc(Energy, IsSpecialBuff)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	if (IsSpecialBuff == 1) then -- Fixed Fire
		MagicDamageMin = Energy / 6 -- Minimum Magic Damage
		MagicDamageMax = Energy / 3 -- Maximum Magic Damage
	else
		MagicDamageMin = Energy / 8 -- Minimum Magic Damage
		MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	end

	return MagicDamageMin, MagicDamageMax
end


-- Character Magic Damage - (Light Wizard - Light Master - Shining Wizard - Luminous Wizard)
function LightWizardMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Lemuria Mage - War Mage - Arch Mage - Mystic Mage)
function LemuriaMageMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 5 -- Minimum Magic Damage
	MagicDamageMax = Energy / 3 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Illusion Knight)
function IllusionKnightMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0

	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage

	return MagicDamageMin, MagicDamageMax
end

-- Character Magic Damage - (Alchemist, Alchemic Magician, Alchemic Master, Alchemic Force, Creator)
function AlchemistMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end
    
-- Character Magic Damage - (Crusader, )
function CrusaderMagicDamageCalc(Energy)
	local MagicDamageMin = 0
	local MagicDamageMax = 0
	
	MagicDamageMin = Energy / 9 -- Minimum Magic Damage
	MagicDamageMax = Energy / 4 -- Maximum Magic Damage
	
	return MagicDamageMin, MagicDamageMax
end


-- Character Attack Speed - for Anti-Hack purpose only, does not take effect in Game for versions lower than w Season 8 Episode 3
function CalcAttackSpeed(Class, Dexterity)
	local AttackSpeed = 0
	local MagicSpeed = 0
	
	if(Class == CLASS_WIZARD) then
		AttackSpeed = 20 + Dexterity / 113
		MagicSpeed = 20 + Dexterity / 113
	elseif(Class == CLASS_KNIGHT) then
		AttackSpeed = 20 + Dexterity / 130
		MagicSpeed = 20 + Dexterity / 130
	elseif(Class == CLASS_ELF) then 
		AttackSpeed = 20 + Dexterity / 120
		MagicSpeed = 20 + Dexterity / 120
	elseif(Class == CLASS_GLADIATOR) then
		AttackSpeed = 20 + Dexterity / 96
		MagicSpeed = 20 + Dexterity / 96
	elseif(Class == CLASS_DARKLORD) then
		AttackSpeed = 20 + Dexterity / 126
		MagicSpeed = 20 + Dexterity / 126
	elseif(Class == CLASS_SUMMONER) then
		AttackSpeed = 20 + Dexterity / 96
		MagicSpeed = 20 + Dexterity / 96
	elseif(Class == CLASS_RAGEFIGHTER) then
		AttackSpeed = 20 + Dexterity / 87
		MagicSpeed = 20 + Dexterity / 87
	elseif(Class == CLASS_GROWLANCER) then
		AttackSpeed = 20 + Dexterity / 115
		MagicSpeed = 20 + Dexterity / 115
	elseif(Class == CLASS_RUNEWIZARD) then
		AttackSpeed = 30 + Dexterity / 75
		MagicSpeed = 30 + Dexterity / 75
	elseif(Class == CLASS_SLAYER) then
		AttackSpeed = 30 + Dexterity / 85
		MagicSpeed = 30 + Dexterity / 85
	elseif(Class == CLASS_GUNCRUSHER) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
    elseif(Class == CLASS_LIGHTWIZARD) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
	elseif(Class == CLASS_LEMURIAMAGE) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
	elseif(Class == CLASS_ALCHEMIST) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
	elseif(Class == CLASS_CRUSADER) then
		AttackSpeed = 30 + Dexterity / 117
		MagicSpeed = 30 + Dexterity / 117
	end
	return AttackSpeed, MagicSpeed
end

-- Character Attack Success Rate - PvM 
function CalcAttackSuccessRate_PvM(Class, Strength, Dexterity, Vitality, Energy, Command, NormalLevel, MasterLevel)
	local AttackSuccessRate = 0
	local TotalLevel = NormalLevel + MasterLevel
	
	if(Class == CLASS_WIZARD) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_KNIGHT) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_ELF) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_GLADIATOR) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_DARKLORD) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100 + Command / 100
	elseif(Class == CLASS_SUMMONER) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_RAGEFIGHTER) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_GROWLANCER) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
		elseif(Class == CLASS_RUNEWIZARD) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_SLAYER) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_GUNCRUSHER) then
		AttackSuccessRate = TotalLevel * 5 + 300 +  Dexterity / 28 + Strength / 100
    elseif(Class == CLASS_LIGHTWIZARD) then
		AttackSuccessRate = TotalLevel * 5 + 300 +  Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_LEMURIAMAGE) then
		AttackSuccessRate = TotalLevel * 5 + 300 +  Dexterity / 28 + Strength / 100
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
		AttackSuccessRate = TotalLevel * 5 + 300 +  Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_ALCHEMIST) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	elseif(Class == CLASS_CRUSADER) then
		AttackSuccessRate = TotalLevel * 5 + 300 + Dexterity / 28 + Strength / 100
	end
	
	return AttackSuccessRate
end	

-- Character Defense Success Rate - PvM
function CalcDefenseSuccessRate_PvM(Class, Strength, Dexterity, Vitality, Energy, NormalLevel, MasterLevel)
	local DefenseSuccessRate = 0
	local TotalLevel = NormalLevel + MasterLevel
	
	if(Class == CLASS_WIZARD) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_KNIGHT) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_ELF) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_GLADIATOR) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_DARKLORD) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_SUMMONER) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_RAGEFIGHTER) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_GROWLANCER) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_RUNEWIZARD) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_SLAYER) then
		DefenseSuccessRate = 50 + Dexterity / 100						   
	elseif(Class == CLASS_GUNCRUSHER) then
		DefenseSuccessRate = 50 + Dexterity / 100
    elseif(Class == CLASS_LIGHTWIZARD) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_LEMURIAMAGE) then
		DefenseSuccessRate = 50 + Dexterity / 100
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_ALCHEMIST) then
		DefenseSuccessRate = 50 + Dexterity / 100
	elseif(Class == CLASS_CRUSADER) then
		DefenseSuccessRate = 50 + Dexterity / 100
	end
	
	return DefenseSuccessRate
end

-- Character Defense - General
function CalcDefense(Class, Strength, Dexterity, IsSpecialBuff)
	local Defense = 0
	
	if(Class == CLASS_WIZARD) then
		Defense = Dexterity / 10
	elseif(Class == CLASS_KNIGHT) then
		Defense = Dexterity / 10
        
        if (IsSpecialBuff == 1) then -- Strong Belief
			Defense = Dexterity / 2
		else
			Defense = Dexterity / 3
		end
        
	elseif(Class == CLASS_ELF) then
		Defense = Dexterity / 25
	elseif(Class == CLASS_GLADIATOR) then
		Defense = Dexterity / 5
	elseif(Class == CLASS_DARKLORD) then
		Defense = Dexterity / 25
	elseif(Class == CLASS_SUMMONER) then
		Defense = Dexterity / 7
	elseif(Class == CLASS_RAGEFIGHTER) then
		Defense = Dexterity / 20
	elseif(Class == CLASS_GROWLANCER) then
		Defense = Dexterity / 10
	elseif(Class == CLASS_RUNEWIZARD) then
		Defense = Dexterity / 10
	elseif(Class == CLASS_SLAYER) then
		Defense = Dexterity / 10							   
	elseif(Class == CLASS_GUNCRUSHER) then
		if (IsSpecialBuff == 1) then -- Fixed Fire
			Defense = Dexterity / 9
		else
			Defense = Dexterity / 7
		end
    elseif(Class == CLASS_LIGHTWIZARD) then
		Defense = Dexterity / 7
	elseif(Class == CLASS_LEMURIAMAGE) then
		Defense = Dexterity / 10
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        Defense = Dexterity / 6
	elseif(Class == CLASS_ALCHEMIST) then
		Defense = Dexterity / 8
	elseif(Class == CLASS_CRUSADER) then
		Defense = Dexterity / 9
	end
	
	return Defense
end

-- Character Attack Success Rate - PvP
function CalcAttackSuccessRate_PvP(Class, Strength, Dexterity, Vitality, Energy, Command, NormalLevel, MasterLevel)
	local AttackRate = 0
	local TotalLevel = NormalLevel + MasterLevel
	
	if(Class == CLASS_WIZARD) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_KNIGHT) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_ELF) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_GLADIATOR) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_DARKLORD) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_SUMMONER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_RAGEFIGHTER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_GROWLANCER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_RUNEWIZARD) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_SLAYER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_GUNCRUSHER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
    elseif(Class == CLASS_LIGHTWIZARD) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_LEMURIAMAGE) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_ALCHEMIST) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	elseif(Class == CLASS_CRUSADER) then
		AttackRate = 200 + Dexterity / 8 + 3 * TotalLevel
	end
	
	return AttackRate
end

-- Character Defense Success Rate - PvP
function CalcDefenseSuccessRate_PvP(Class, Strength, Dexterity, Vitality, Energy, NormalLevel, MasterLevel)
	local DefenseRate = 0
	local TotalLevel = NormalLevel + MasterLevel
	
	if(Class == CLASS_WIZARD) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_KNIGHT) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_ELF) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_GLADIATOR) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_DARKLORD) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_SUMMONER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_RAGEFIGHTER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_GROWLANCER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_RUNEWIZARD) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_SLAYER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_GUNCRUSHER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
    elseif(Class == CLASS_LIGHTWIZARD) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_LEMURIAMAGE) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_ALCHEMIST) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	elseif(Class == CLASS_CRUSADER) then
		DefenseRate = 100 + Dexterity / 17 + 2 * TotalLevel
	end
	
	return DefenseRate
end	

-- Character Elemental Attack - General
function ElementalDamageCalc(Class, Strength, Dexterity, Vitality, Energy, Command, ItemMinDamage, ItemMaxDamage)
	local MinDamage = 0
	local MaxDamage = 0
	
	if(Class == CLASS_WIZARD) then
		MinDamage = ItemMinDamage * 2 + (Energy / 15)
	    MaxDamage = ItemMaxDamage * 2 + (Energy / 6)
        
	elseif(Class == CLASS_KNIGHT) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_ELF) then
		MinDamage = ItemMinDamage * 2 + (Strength / 15)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_GLADIATOR) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_DARKLORD) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_SUMMONER) then
		MinDamage = ItemMinDamage * 2 + (Energy / 15)
	    MaxDamage = ItemMaxDamage * 2 + (Energy / 6)
        
	elseif(Class == CLASS_RAGEFIGHTER) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_GROWLANCER) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)

	elseif(Class == CLASS_RUNEWIZARD) then
		MinDamage = ItemMinDamage * 2 + (Energy / 15)
	    MaxDamage = ItemMaxDamage * 2 + (Energy / 6)
        
	elseif(Class == CLASS_SLAYER) then
		MinDamage = ItemMinDamage * 2 + (Strength / 14)
	    MaxDamage = ItemMaxDamage * 2 + (Strength / 6)
        
	elseif(Class == CLASS_GUNCRUSHER) then
		MinDamage = ItemMinDamage + (Energy / 5)
		MaxDamage = ItemMaxDamage + (Energy / 4)
        
    elseif(Class == CLASS_LIGHTWIZARD) then
		MinDamage = ItemMinDamage + (Energy / 5)
		MaxDamage = ItemMaxDamage + (Energy / 3)
        
	elseif(Class == CLASS_LEMURIAMAGE) then
		MinDamage = ItemMinDamage + (Dexterity / 8)
		MaxDamage = ItemMaxDamage + (Dexterity / 5)
    
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        MinDamage = ItemMinDamage + (Dexterity / 10)
		MaxDamage = ItemMaxDamage + (Dexterity / 7)
        
	elseif(Class == CLASS_ALCHEMIST) then
		MinDamage = ItemMinDamage + (Energy / 6)
		MaxDamage = ItemMaxDamage + (Energy / 4)
        
	elseif(Class == CLASS_CRUSADER) then
		MinDamage = ItemMinDamage + (Strength / 7)
		MaxDamage = ItemMaxDamage + (Strength / 5)
	end
	
	return MinDamage, MaxDamage
end


function ElementalAttackRateCalc_MvP(Class, NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy, Command)
	local AttackSuccessRate = 0
	local TotalLevel = NormalLevel + MasterLevel

	if(Class == CLASS_WIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_KNIGHT) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_ELF) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GLADIATOR) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_DARKLORD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_SUMMONER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_RAGEFIGHTER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GROWLANCER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_RUNEWIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_SLAYER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GUNCRUSHER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
    elseif(Class == CLASS_LIGHTWIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_LEMURIAMAGE) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_ALCHEMIST) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_CRUSADER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	end

	return AttackSuccessRate
end

-- Character Elemental Attack Rate PvP - General
function ElementalAttackRateCalc_PvP(Class, NormalLevel, MasterLevel, Strength, Dexterity, Vitality, Energy, Command)
	local AttackSuccessRate = 0
	local TotalLevel = NormalLevel + MasterLevel

	if(Class == CLASS_WIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_KNIGHT) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_ELF) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GLADIATOR) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_DARKLORD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_SUMMONER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_RAGEFIGHTER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GROWLANCER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_RUNEWIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_SLAYER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_GUNCRUSHER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
    elseif(Class == CLASS_LIGHTWIZARD) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_LEMURIAMAGE) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_ALCHEMIST) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	elseif(Class == CLASS_CRUSADER) then
		AttackSuccessRate = (3 * Dexterity / 2) + (5 * TotalLevel) + (Strength / 4)
	end

	return AttackSuccessRate
end


-- Character Elemental Defense - General
function ElementalDefenseCalc(Class, Dexterity)
	local Defense = 0
	
	if(Class == CLASS_WIZARD) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_KNIGHT) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_ELF) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_GLADIATOR) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_DARKLORD) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_SUMMONER) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_RAGEFIGHTER) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_GROWLANCER) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_RUNEWIZARD) then
		Defense = Dexterity / 9
    elseif(Class == CLASS_SLAYER) then
		Defense = Dexterity / 9							   
	elseif(Class == CLASS_GUNCRUSHER ) then
		Defense = Dexterity / 9				
    elseif(Class == CLASS_LIGHTWIZARD) then
		Defense = Dexterity / 9				
	elseif(Class == CLASS_LEMURIAMAGE) then
		Defense = Dexterity / 9				
    elseif(Class == CLASS_ILLUSIONKNIGHT) then
        Defense = Dexterity / 9		
	elseif(Class == CLASS_ALCHEMIST) then
		Defense = Dexterity / 9
	elseif(Class == CLASS_CRUSADER) then
		Defense = Dexterity / 9
	end
	
	return Defense
end

-- Character Elemental Defense Success Rate - General
function ElementalDefenseRateCalc(Class, Strength, Dexterity, Energy, Vitality, Command)
	local DefenseRate = 0
	
	if(Class == CLASS_WIZARD) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_KNIGHT) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_ELF) then
		DefenseRate = Dexterity / 4
	elseif(Class == CLASS_GLADIATOR) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_DARKLORD) then
		DefenseRate = Dexterity / 7
	elseif(Class == CLASS_SUMMONER) then
		DefenseRate = Dexterity / 4
	elseif(Class == CLASS_RAGEFIGHTER) then
		DefenseRate = Dexterity / 10
	elseif(Class == CLASS_GROWLANCER) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_RUNEWIZARD) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_SLAYER) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_GUNCRUSHER) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_LIGHTWIZARD) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_LEMURIAMAGE) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_ILLUSIONKNIGHT) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_ALCHEMIST) then
		DefenseRate = Dexterity / 3
	elseif(Class == CLASS_CRUSADER) then
		DefenseRate = Dexterity / 3
	end
	
	return DefenseRate
end

function CalcAbilityGauge(Class, Strength, Dexterity, Vitality, Energy, Leadership, NormalLevel, MasterLevel)
	local AG = 0
	local TotalLevel = NormalLevel + MasterLevel
	
	if(Class == CLASS_WIZARD) then
		AG = (Strength * 0.2) + (Dexterity * 0.4) + (Vitality * 0.3) + (Energy * 0.2)
	elseif(Class == CLASS_KNIGHT) then
		AG = (Strength * 0.15) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 1.0)
	elseif(Class == CLASS_ELF) then
		AG = (Strength * 0.3) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 0.2)
	elseif(Class == CLASS_GLADIATOR) then
		AG = (Strength * 0.2) + (Dexterity * 0.25) + (Vitality * 0.3) + (Energy * 0.15)
	elseif(Class == CLASS_DARKLORD) then
		AG = (Strength * 0.3) + (Dexterity * 0.2) + (Vitality * 0.1) + (Energy * 0.15) + (Leadership * 0.3)
	elseif(Class == CLASS_SUMMONER) then
		AG = (Strength * 0.2) + (Dexterity * 0.25) + (Vitality * 0.3) + (Energy * 0.15)
	elseif(Class == CLASS_RAGEFIGHTER) then
		AG = (Strength * 0.15) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 1.0)
	elseif(Class == CLASS_GROWLANCER) then
		AG = (Strength * 0.15) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 1.0)
	elseif(Class == CLASS_RUNEWIZARD) then
		AG = (Strength * 0.15) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 1.0)
	elseif(Class == CLASS_SLAYER) then
		AG = (Strength * 0.15) + (Dexterity * 0.2) + (Vitality * 0.3) + (Energy * 1.0)
	elseif(Class == CLASS_GUNCRUSHER) then
		AG = (Strength * 0.2) + (Dexterity * 0.25) + (Vitality * 0.3) + (Energy * 0.15)
	elseif(Class == CLASS_LIGHTWIZARD) then
		AG = (Strength * 0.2) + (Dexterity * 0.24) + (Vitality * 0.2) + (Energy * 0.4)
	elseif(Class == CLASS_LEMURIAMAGE) then
		AG = (Strength * 0.2) + (Dexterity * 0.24) + (Vitality * 0.2) + (Energy * 0.4)
	elseif(Class == CLASS_ILLUSIONKNIGHT) then
		AG = (Strength * 0.3) + (Dexterity * 0.5) + (Vitality * 0.2) + (Energy * 0.2)
	elseif(Class == CLASS_ALCHEMIST) then
		AG = (Strength * 0.2) + (Dexterity * 0.2) + (Vitality * 0.2) + (Energy * 0.4)
	elseif(Class == CLASS_CRUSADER) then
		AG = (Strength * 0.3) + (Dexterity * 0.5) + (Vitality * 0.2) + (Energy * 0.2)
	end
	
	return AG
end

-- Only for Dark Knight, Magic Gladiator, slayer
function CalcTwoSameWeaponBonus(AtkMinLeft, AtkMaxLeft, AtkMinRight, AtkMaxRight, Class)
	local OutDamageMinLeft = 0
	local OutDamageMaxLeft = 0
	local OutDamageMinRight = 0
	local OutDamageMaxRight = 0
	
	OutDamageMinLeft = AtkMinLeft * 65 / 100
	OutDamageMinRight = AtkMinRight * 65 / 100
	OutDamageMaxLeft = AtkMaxLeft * 65 / 100
	OutDamageMaxRight = AtkMaxRight * 65 / 100
	
	return OutDamageMinLeft, OutDamageMinRight, OutDamageMaxLeft, OutDamageMaxRight
end

-- Only for Dark Knight, Magic Gladiator and Dark Lord, slayer
function CalcTwoDifferentWeaponBonus(AtkMinLeft, AtkMaxLeft, AtkMinRight, AtkMaxRight, Class)
	local OutDamageMinLeft = 0
	local OutDamageMaxLeft = 0
	local OutDamageMinRight = 0
	local OutDamageMaxRight = 0
	
	OutDamageMinLeft = AtkMinLeft * 55 / 100
	OutDamageMinRight = AtkMinRight * 55 / 100
	OutDamageMaxLeft = AtkMaxLeft * 55 / 100
	OutDamageMaxRight = AtkMaxRight * 55 / 100
	
	return OutDamageMinLeft, OutDamageMinRight, OutDamageMaxLeft, OutDamageMaxRight
end

-- Only for Rage Fighter
function CalcRageFighterTwoWeaponBonus(AtkMinLeft, AtkMaxLeft, AtkMinRight, AtkMaxRight)
	local OutDamageMinLeft = 0
	local OutDamageMaxLeft = 0
	local OutDamageMinRight = 0
	local OutDamageMaxRight = 0
	
	OutDamageMinLeft = AtkMinLeft * 51 / 100
	OutDamageMinRight = AtkMinRight * 51 / 100
	OutDamageMaxLeft = AtkMaxLeft * 51 / 100
	OutDamageMaxRight = AtkMaxRight * 51 / 100
	
	return OutDamageMinLeft, OutDamageMinRight, OutDamageMaxLeft, OutDamageMaxRight
end

-- Dark Horse Defense Bonus
function CalcDarkHorseDefenseBonus(Dexterity, PetLevel)
 local AddDefense = Dexterity / 20 + 5 + PetLevel * 2

 return AddDefense
end

-- Penalty Damage calculation from user, Damage Correction of Monster is configured from MonsterList.xml
function CalcPenaltyDamageFromUser(UserLevel, UserMapNumber, UserDamageCorrection, PenaltyLevel, MonsterClass, MonsterLevel, MonsterDamageCorrection, InDamage)
	local LevelDiff = PenaltyLevel - UserLevel
	local DamageCorrectionDiff = MonsterDamageCorrection - UserDamageCorrection
	local OutDamage = InDamage

	if LevelDiff <= 0 then
		return OutDamage
	end

    if (LevelDiff > 7) then
        LevelDiff = 7
    end

    if DamageCorrectionDiff < 0 then
        DamageCorrectionDiff = 0
    end

    OutDamage = OutDamage - (OutDamage * ((LevelDiff * 10) + DamageCorrectionDiff) / 100)
    return OutDamage
end

-- Penalty Damage calculation from monster, Damage Correction of Monster is configured from MonsterList.xml
function CalcPenaltyDamageFromMonster(UserLevel, UserMapNumber, UserDamageCorrection, PenaltyLevel, MonsterClass, MonsterLevel, MonsterDamageCorrection, InDamage)
	local LevelDiff = PenaltyLevel - UserLevel
	local DamageCorrectionDiff = MonsterDamageCorrection - UserDamageCorrection
	local OutDamage = InDamage

	if LevelDiff <= 0 then
		return OutDamage
	end

    if LevelDiff > 7 then
        LevelDiff = 7
    end

    if DamageCorrectionDiff < 0 then
        DamageCorrectionDiff = 0
    end

    OutDamage = OutDamage + (OutDamage * ((LevelDiff * 10) + DamageCorrectionDiff) / 100)
    return OutDamage
end																			   


function ExpansionWizardryCalc_Level1(Class, Energy, MagicDamageMax, SkillTreeValue)
	local SkillEffect1 = 0
	local SkillEffect2 = 0
	local SkillTime = 1800

	if (Class == CLASS_WIZARD) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LIGHTWIZARD) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LEMURIAMAGE) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	end

	return SkillEffect1, SkillEffect2, SkillTime
end

function ExpansionWizardryCalc_Level2(Class, Energy, MagicDamageMax, SkillTreeValue)
	local SkillEffect1 = 0
	local SkillEffect2 = 0
	local SkillTime = 1800

	if (Class == CLASS_WIZARD) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_RUNEWIZARD) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LIGHTWIZARD) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_LEMURIAMAGE) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	elseif (Class == CLASS_ALCHEMIST) then
		SkillEffect1 = Energy / 9 * 0.20
		SkillEffect2 = MagicDamageMax / 100.0 * SkillTreeValue
	end

	return SkillEffect1, SkillEffect2, SkillTime
end

-- Adjusts extra damage min/max before it is forwarded to the target
function ExtraDamageCalc(UserLevel, UserMasterLevel, MonsterLevel, Class, Strength, Dexterity, Vitality, Energy, InDamageMin, InDamageMax)
	local OutDamageMin = InDamageMin
	local OutDamageMax = InDamageMax
	
	return OutDamageMin, OutDamageMax
end

-- Scales extra damage by type for player attackers
function ExtraDamageTypeCalc(InDamage, ExtraDamageType)
	local OutDamage = 0
	
	if (ExtraDamageType == 0) then
		OutDamage = InDamage * 1.0
	elseif (ExtraDamageType == 1) then
		OutDamage = InDamage * 0.6
	elseif (ExtraDamageType == 2) then
		OutDamage = InDamage * 0.3
	end
	
	return OutDamage
end

-- Final extra damage adjustment during attack, based on attacker/target type (1=user, 2=monster) and class
function ExtraDamageAttack(Type, Class, TargetType, TargetClass, InExtraDamage, ExtraDamageType)
	local OutDamage = InExtraDamage
	
	if (ExtraDamageType == 0) then
		OutDamage = InExtraDamage
	elseif (ExtraDamageType == 1) then
		OutDamage = InExtraDamage
	elseif (ExtraDamageType == 2) then
		OutDamage = InExtraDamage
	end
	
	return OutDamage
end

-- Magic Gladiator Combat Power Increase for skills based on Energy when attacking with Staff
-- For Combat Power formula for skills based on Strength/Agiliy when attacking with Swords refer to FormulaData.xml, CombatPower section, ID 26
function GladiatorChaosAttackPowerCalc(Strength, Dexterity, Vitality, Energy)
	local ChaosAttackPower = 10 + (Strength / 1000) + (Dexterity / 1000)
	
	return ChaosAttackPower
end

-- Illusion Knight Illusion Attack Power formula
function IllusionKnightIllusionAttackPowerCalc(Strength, Dexterity, Vitality, Energy)
	local IllusionAttackPower = 5 + (Strength / 12000) + (Dexterity / 12000)
	
	return IllusionAttackPower
end