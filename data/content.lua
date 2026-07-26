---------------------------
-- Initialize Addon vars --
---------------------------
local _, vars = ...
local ReputationGuide = vars

function REP_InitEnFactionGains(guildName, guildCapBase)
  ReputationGuide:SetZoneIdsBasedOnExpansion()
  local zone = ReputationGuide.zone

  if (not ReputationGuide.IsAlliance) and (not ReputationGuide.IsHorde) then
    local locFaction = UnitFactionGroup("player")
    if (locFaction == FACTION_ALLIANCE) then ReputationGuide.IsAlliance = true end
    if (locFaction == FACTION_HORDE) then ReputationGuide.IsHorde = true end
  end

--------------------------------------------------
-- Factions released 'during' Vanilla/Classic
--------------------------------------------------
	---------------------------
	-- Steamwheedle Cartel 169
	---------------------------
	---- Quests
	if (not ReputationGuide.AfterWotlk) then
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(169, 1, 8, "Free Knot!", 150, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(169, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(169, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(169, 1, 8, "The Gordok Ogre Suit", 50, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		else
			REP_AddQuest(169, 1, 8, "Free Knot!", 350, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(169, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(169, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(169, 1, 8, "The Gordok Ogre Suit", 75, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		end
		---- Mobs
		REP_AddMob(169, 1, 7, "Wastewander Shadow Mage", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Wastewander Assassin", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Wastewander Rogue", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Wastewander Thief", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Wastewander Bandit", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Southsea Freebooter", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Southsea Pirate", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Southsea Dock Worker", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Southsea Swashbuckler", 2.5, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Andre Firebeard", 13, zone.Tanaris)
		REP_AddMob(169, 1, 7, "Southsea Brigand", 2.5, zone.The_Barrens)
		REP_AddMob(169, 1, 7, "Southsea Cannoneer", 2.5, zone.The_Barrens)
		REP_AddMob(169, 1, 7, "Southsea Cutthroat", 2.5, zone.The_Barrens)
		REP_AddMob(169, 1, 7, "Southsea Privateer", 2.5, zone.The_Barrens)
		REP_AddMob(169, 1, 7, "Baron Longshore", 12.5, zone.The_Barrens)
	else
    if not ReputationGuide.ShowTheWarWithinPhaseTwo then
      ---- Mobs
      REP_AddMob(169, 1, 7, 11, 5, zone.The_Cape_of_Stranglethorn)
      REP_AddMob(169, 1, 7, 12, 2.5, zone.The_Cape_of_Stranglethorn)
      REP_AddMob(169, 1, 7, 13, 2.5, zone.The_Cape_of_Stranglethorn)
      REP_AddMob(169, 1, 7, 17, 7.5, zone.The_Cape_of_Stranglethorn)
      REP_AddMob(169, 1, 7, 14, 5, zone.Northern_Stranglethorn)
      REP_AddMob(169, 1, 7, 15, 12.5, zone.Northern_Stranglethorn)
      REP_AddMob(169, 1, 7, 15, 7.5, zone.Northern_Stranglethorn)
      REP_AddMob(169, 1, 7, "Cap'n Garvey & Alicia Cuthbert", 5, zone.Northern_Barrens)
    end
	end

	---------------------------
	-- Booty Bay 21
	---------------------------
	---- Quests
	REP_AddQuest(21, 1, 3, 9259, 500, {[4306] = 40, [2604] = 4})
	REP_AddQuest(21, 1, 3, 9266, 250, {[14047] = 40, [3857] = 4})
	REP_AddQuest(21, 1, 3, 9268, 250, {[4338] = 40, [3466] = 4})
	REP_AddQuest(21, 1, 3, 9267, 250, {[2589] = 40, [3371] = 4})
	if (not ReputationGuide.AfterWotlk) then
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(21, 1, 8, "Free Knot!", 150, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(21, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(21, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(21, 1, 8, "The Gordok Ogre Suit", 50, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		else
			REP_AddQuest(21, 1, 8, "Free Knot!", 350, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(21, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(21, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(21, 1, 8, "The Gordok Ogre Suit", 75, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		end
		---- Mobs
		REP_AddMob(21, 1, 8, "Wastewander Shadow Mage", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Wastewander Assassin", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Wastewander Rogue", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Wastewander Thief", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Wastewander Bandit", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Southsea Freebooter", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Southsea Pirate", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Southsea Dock Worker", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Southsea Swashbuckler", 2.5, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Andre Firebeard", 13, zone.Tanaris)
		REP_AddMob(21, 1, 8, "Southsea Brigand", 2.5, zone.The_Barrens)
		REP_AddMob(21, 1, 8, "Southsea Cannoneer", 2.5, zone.The_Barrens)
		REP_AddMob(21, 1, 8, "Southsea Cutthroat", 2.5, zone.The_Barrens)
		REP_AddMob(21, 1, 8, "Southsea Privateer", 2.5, zone.The_Barrens)
		REP_AddMob(21, 1, 8, "Baron Longshore", 12.5, zone.The_Barrens)
	else
    ---- Mobs
    REP_AddMob(21, 1, 7, 11, 5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(21, 1, 7, 12, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(21, 1, 7, 13, 2.5, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(21, 1, 7, 17, 7.5, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(21, 1, 7, 14, 5, zone.Northern_Stranglethorn)
    REP_AddMob(21, 1, 7, 15, 12.5, zone.Northern_Stranglethorn)
    REP_AddMob(21, 1, 7, 15, 7.5, zone.Northern_Stranglethorn)
    REP_AddMob(21, 1, 7, "Cap'n Garvey & Alicia Cuthbert", 5, zone.Northern_Barrens)
	end

	---------------------------
	-- Everlook 577
	---------------------------
	---- Quests
	REP_AddQuest(577, 1, 3, 9266, 500, {[14047] = 40, [3857] = 4})
	REP_AddQuest(577, 1, 3, 9268, 250, {[4338] = 40, [3466] = 4})
	REP_AddQuest(577, 1, 3, 9267, 250, {[2589] = 40, [3371] = 4})
	REP_AddQuest(577, 1, 3, 9259, 250, {[4306] = 40, [2604] = 4})
	if (not ReputationGuide.AfterWotlk) then
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(577, 1, 8, "Free Knot!", 150, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(577, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(577, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(577, 1, 8, "The Gordok Ogre Suit", 50, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		else
			REP_AddQuest(577, 1, 8, "Free Knot!", 350, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(577, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(577, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(577, 1, 8, "The Gordok Ogre Suit", 75, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		end
		---- Mobs
		REP_AddMob(577, 1, 8, "Wastewander Shadow Mage", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Wastewander Assassin", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Wastewander Rogue", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Wastewander Thief", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Wastewander Bandit", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Southsea Freebooter", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Southsea Pirate", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Southsea Dock Worker", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Southsea Swashbuckler", 2.5, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Andre Firebeard", 13, zone.Tanaris)
		REP_AddMob(577, 1, 8, "Southsea Brigand", 2.5, zone.The_Barrens)
		REP_AddMob(577, 1, 8, "Southsea Cannoneer", 2.5, zone.The_Barrens)
		REP_AddMob(577, 1, 8, "Southsea Cutthroat", 2.5, zone.The_Barrens)
		REP_AddMob(577, 1, 8, "Southsea Privateer", 2.5, zone.The_Barrens)
		REP_AddMob(577, 1, 8, "Baron Longshore", 12.5, zone.The_Barrens)
	else
		---- Mobs
		REP_AddMob(577, 1, 7, 11, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(577, 1, 7, 12, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(577, 1, 8, 13, 5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(577, 1, 7, 17, 12.5, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(577, 1, 7, 14, 2.5, zone.Northern_Stranglethorn)
		REP_AddMob(577, 1, 8, 15, 7.5, zone.Northern_Stranglethorn)
		REP_AddMob(577, 1, 8, 15, 7.5, zone.Northern_Stranglethorn)
		REP_AddMob(577, 1, 8, "Cap'n Garvey & Alicia Cuthbert", 12.5, zone.Northern_Barrens)
	end

	---------------------------
	-- Gadgetzan 369
	---------------------------
	---- Quests
	REP_AddQuest(369, 1, 3, 9268, 500, {[4338] = 40, [3466] = 4})
	REP_AddQuest(369, 1, 3, 9266, 250, {[14047] = 40, [3857] = 4})
	REP_AddQuest(369, 1, 3, 9267, 250, {[2589] = 40, [3371] = 4})
	REP_AddQuest(369, 1, 3, 9259, 250, {[4306] = 40, [2604] = 4})
	if (not ReputationGuide.AfterWotlk) then
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(369, 1, 8, "Free Knot!", 150, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(369, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(369, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(369, 1, 8, "The Gordok Ogre Suit", 50, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		else
			REP_AddQuest(369, 1, 8, "Free Knot!", 350, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(369, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(369, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(369, 1, 8, "The Gordok Ogre Suit", 75, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		end
		---- Mobs
		REP_AddMob(369, 1, 5, "Wastewander Shadow Mage", 5, zone.Tanaris)
		REP_AddMob(369, 1, 5, "Wastewander Assassin", 5, zone.Tanaris)
		REP_AddMob(369, 1, 5, "Wastewander Rogue", 5, zone.Tanaris)
		REP_AddMob(369, 1, 5, "Wastewander Thief", 5, zone.Tanaris)
		REP_AddMob(369, 1, 5, "Wastewander Bandit", 5, zone.Tanaris)
		REP_AddMob(369, 1, 5, "Caliph Scorpidsting", 15, zone.Tanaris)
		REP_AddMob(369, 1, 6, "Southsea Freebooter", 5, zone.Tanaris)
		REP_AddMob(369, 1, 6, "Southsea Pirate", 5, zone.Tanaris)
		REP_AddMob(369, 1, 6, "Southsea Dock Worker", 5, zone.Tanaris)
		REP_AddMob(369, 1, 6, "Southsea Swashbuckler", 5, zone.Tanaris)
		REP_AddMob(369, 1, 6, "Andre Firebeard", 25, zone.Tanaris)
		REP_AddMob(369, 1, 8, "Southsea Brigand", 2.5, zone.The_Barrens)
		REP_AddMob(369, 1, 8, "Southsea Cannoneer", 2.5, zone.The_Barrens)
		REP_AddMob(369, 1, 8, "Southsea Cutthroat", 2.5, zone.The_Barrens)
		REP_AddMob(369, 1, 8, "Southsea Privateer", 2.5, zone.The_Barrens)
		REP_AddMob(369, 1, 8, "Baron Longshore", 12.5, zone.The_Barrens)
	else
		---- Mobs
		REP_AddMob(369, 1, 8, 11, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(369, 1, 8, 12, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(369, 1, 7, 13, 5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(369, 1, 8, 17, 12.5, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(369, 1, 7, 14, 2.5, zone.Northern_Stranglethorn)
		REP_AddMob(369, 1, 8, 15, 7.5, zone.Northern_Stranglethorn)
		REP_AddMob(369, 1, 7, 15, 12.5, zone.Northern_Stranglethorn)
		REP_AddMob(369, 1, 7, "Cap'n Garvey & Alicia Cuthbert", 25, zone.Northern_Barrens)
	end

	---------------------------
	-- Ratchet 470
	---------------------------
	---- Quests
	REP_AddQuest(470, 1, 3, 9267, 500, {[2589] = 40, [3371] = 4})
	REP_AddQuest(470, 1, 3, 9266, 250, {[14047] = 40, [3857] = 4})
	REP_AddQuest(470, 1, 3, 9268, 250, {[4338] = 40, [3466] = 4})
	REP_AddQuest(470, 1, 3, 9259, 250, {[4306] = 40, [2604] = 4})
	if (not ReputationGuide.AfterWotlk) then
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(470, 1, 8, "Free Knot!", 150, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(470, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(470, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(470, 1, 8, "The Gordok Ogre Suit", 50, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		else
			REP_AddQuest(470, 1, 8, "Free Knot!", 350, {[18250] = 1}) -- Free Knot! (Gordok Shackle Key) QuestID: 5525
			REP_AddQuest(470, 1, 8, "Refuel for the Zapping", 25, {[18958] = 6}) -- Refuel for the Zapping (Water Elemental Core) QuestID: 7726
			REP_AddQuest(470, 1, 8, "Again With the Zapped Giants", 25, {[18956] = 10}) -- Again With the Zapped Giants (Miniaturization Residue) QuestID: 7725
			REP_AddQuest(470, 1, 8, "The Gordok Ogre Suit", 75, {[18240] = 1, [14048] = 4, [8170] = 8, [14341] = 2}) -- The Gordok Ogre Suit (repeatable) QuestID: 5519
		end
		---- Mobs
		REP_AddMob(470, 1, 8, "Wastewander Shadow Mage", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Wastewander Assassin", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Wastewander Rogue", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Wastewander Thief", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Wastewander Bandit", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Southsea Freebooter", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Southsea Pirate", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Southsea Dock Worker", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Southsea Swashbuckler", 2.5, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Andre Firebeard", 13, zone.Tanaris)
		REP_AddMob(470, 1, 8, "Caliph Scorpidsting", 8, zone.Tanaris)
		REP_AddMob(470, 1, 7, "Southsea Brigand", 5, zone.The_Barrens)
		REP_AddMob(470, 1, 7, "Southsea Cannoneer", 5, zone.The_Barrens)
		REP_AddMob(470, 1, 7, "Baron Longshore", 25, zone.The_Barrens)
		REP_AddMob(470, 1, 7, "Southsea Cutthroat", 5, zone.The_Barrens)
		REP_AddMob(470, 1, 7, "Southsea Privateer", 5, zone.The_Barrens)
	else
		---- Mobs
		REP_AddMob(470, 1, 8, 11, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(470, 1, 8, 12, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(470, 1, 8, 13, 2.5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(470, 1, 7, 17, 12.5, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(470, 1, 7, 14, 2.5, zone.Northern_Stranglethorn)
		REP_AddMob(470, 1, 7, 15, 7.5, zone.Northern_Stranglethorn)
		REP_AddMob(470, 1, 8, 15, 7.5, zone.Northern_Stranglethorn)
		REP_AddMob(470, 1, 8, "Cap'n Garvey & Alicia Cuthbert", 12.5, zone.Northern_Barrens)
	end

	---------------------------
	-- Bloodsail Buccaneers 87
	---------------------------
	---- Quests
	REP_AddQuest(87, 5, 8, "Dressing the Part", 10, nil, nil, false) -- QuestID: 9272 ("Dressing the Part")
	REP_AddQuest(87, 5, 8, "Avast Ye, Scallywag", 25, nil, nil, false) -- QuestID: 1036 ("Avast Ye, Scallywag")
	if (ReputationGuide.IsClassic) then
		REP_AddQuest(87, 5, 8, "Avast Ye, Admiral!", 200, nil, nil, false) -- QuestID: 4621 ("Avast Ye, Admiral!")
	else
		REP_AddQuest(87, 5, 8, "Avast Ye, Admiral!", 500, nil, nil, false) -- QuestID: 4621 ("Avast Ye, Admiral!")
	end
	if (not ReputationGuide.AfterWotlk) then
		---- Mobs
		REP_AddMob(87, 1, 6, "Booty Bay innkeepers/traders/bankers/auctioneers", 5, zone.Stranglethorn_Vale)
		REP_AddMob(87, 1, 6, "Booty Bay Bruiser", 25, zone.Stranglethorn_Vale)
		REP_AddMob(87, 1, 6, "Booty Bay Elite", 25, zone.Stranglethorn_Vale)
		REP_AddMob(87, 1, 6, "Baron Revilgaz", 5, zone.Stranglethorn_Vale)
		REP_AddMob(87, 1, 6, "Captain Steelgut", 25, zone.Arathi_Highlands)
		REP_AddMob(87, 1, 6, "First Mate Nilzlix", 5, zone.Arathi_Highlands)
		REP_AddMob(87, 1, 6, "Doctor Draxlegauge", 5, zone.Arathi_Highlands) -- Might only give 1 ReputationGuide.
		REP_AddMob(87, 1, 2, "Shakes O'Breen", 5, zone.Arathi_Highlands)
		REP_AddMob(87, 1, 6, "Blackwater Deckhand", 5, zone.Arathi_Highlands)
		REP_AddMob(87, 1, 6, "Deckhand Moishe", 5, zone.Arathi_Highlands)
		REP_AddMob(87, 1, 7, "Jazzrik", 5, zone.Badlands)
		if (ReputationGuide.AfterTBC) then
			REP_AddMob(87, 1, 8, "High Admiral 'Shelly' Jorrik", 5, zone.Dun_Morogh) -- Double check rep cutoff after wotlk classic
		end
	else
		---- Mobs
		REP_AddMob(87, 1, 8, "Booty Bay Bruiser & Elite", 25, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(87, 1, 7, "Some Booty Bay Named", 5, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(87, 1, 7, "Most Booty Bay Named", 1, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(87, 1, 7, "Baron Revilgaz & Grizzlowe", 25, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(87, 1, 7, "Wharfmaster Lozgil", 15, zone.The_Cape_of_Stranglethorn)
		REP_AddMob(87, 1, 7, "Viznik & Rickle Goldgrubber (bankers)", 25, zone.The_Cape_of_Stranglethorn)
    REP_AddMob(87, 1, 7, "Most Faldir's Cove Named", 5, zone.Arathi_Highlands)
	end

	---------------------------
	-- Argent Dawn 529
	---------------------------
	if (not ReputationGuide.AfterWotlk) then
		---- Quests
		REP_AddQuest(529, 4, 8, "Minion's Scourgestones", 25, {[12840] = 20}) -- Minion's Scourgestones QuestID: 5510
		REP_AddQuest(529, 4, 8, "Invader's Scourgestones", 25, {[12841] = 10}) -- Invader's Scourgestones QuestID: 5509
		REP_AddQuest(529, 4, 8, "Corruptor's Scourgestone", 25, {[12843] = 1}) -- Corruptor's Scourgestone QuestID: 5508
		REP_AddQuest(529, 4, 8, 9132, 10, {[22528] = 30}) -- Dark Iron Scraps QuestID: 9132
		REP_AddQuest(529, 4, 8, 9127, 10, {[22526] = 30}) -- Bone Fragments QuestID: 9127
		REP_AddQuest(529, 4, 8, 9129, 10, {[22527] = 30}) -- Core of Elements QuestID: 9129
		REP_AddQuest(529, 4, 8, 9125, 10, {[22524] = 30}) -- Crypt Fiend Parts QuestID: 9125
		REP_AddQuest(529, 4, 8, "Gahrron's Withering Cauldron", 25, {[13320] = 1, [13354] = 4, [14047] = 4}) -- Gahrron's Withering Cauldron QuestID: 5227
		REP_AddQuest(529, 4, 8, "Dalson's Tears Cauldron", 25, {[13320] = 1, [13356] = 5, [14047] = 4}) -- Dalson's Tears Cauldron QuestID: 5221
		REP_AddQuest(529, 4, 8, "Felstone Field Cauldron", 25, {[13320] = 1, [13357] = 6, [14047] = 4}) -- Felstone Field Cauldron QuestID: 5218
		REP_AddQuest(529, 4, 8, "Writhing Haunt Cauldron", 25, {[13320] = 1, [13356] = 5, [14047] = 4}) -- Writhing Haunt Cauldron QuestID: 5224
		---- Items
		REP_AddItems(529, 4, 8, 25, {[12844] = 1}) -- Argent Dawn Valor Token
		---- Mobs
		REP_AddMob(529, 4, 5, "Non-Elites in Plaguelands", 5)
		REP_AddMob(529, 4, 6, "Elites and Shadowmages Plaguelands", 5)
		REP_AddMob(529, 4, 6, "Cauldron Lords", 12)
		if(ReputationGuide.IsClassic) then
      REP_AddMob(529, 4, 6, 1, 5, zone.Stratholme)
      REP_AddMob(529, 4, 6, 1, 5, 'ScholomanceOLD')
			-- REP_AddMob(529, 4, 7, "Trash mobs in Stratholme and Scholomance", 5)
      -- REP_AddMob(529, 4, 7, "Trash mobs in Stratholme and Scholomance", 5)
		else
      REP_AddMob(529, 4, 6, 1, 10, zone.Stratholme)
      REP_AddMob(529, 4, 6, 1, 10, 'ScholomanceOLD')
			-- REP_AddMob(529, 4, 8, "Trash mobs in Stratholme and Scholomance", 5)
		end
    
		REP_AddMob(529, 4, 8, 3, 25, zone.Stratholme)
    REP_AddMob(529, 4, 8, 3, 25, 'ScholomanceOLD')
		-- REP_AddMob(529, 4, 8, "Bosses in Stratholme and Scholomance", 25)
	else
		---- Quests
	  REP_AddQuest(529, 7, 8, "Aberrations of Bone", 2000) -- Aberrations of Bone QuestID: 28756
		if (ReputationGuide.AfterLegion) then
			REP_AddQuest(529, 7, 8, "Annals of the Silver Hand", 2000) -- Annals of the Silver Hand QuestID: 28755
		end
		---- General
	  REP_AddGeneral(529, 3, 6, "Fiona's Caravan Quests", 24000, "Fiona's Caravan Quests", "Fiona's Caravan Quests until '[42] Argent Call: The Trial of the Crypt will give enough reputation to reach Revered reputation.")
	end

	---------------------------
	-- Darkmoon Faire 909
	---------------------------
	-- TODO: Find a way to work around the weird rep cut off of 2500/6000.
	---- Quests
	if (ReputationGuide.IsClassic) then
		---- Quests
		REP_AddQuest(909, 4, 4, 7881, 100, {[2309] = 3}) -- Carnival Boots QuestID: 7881
		REP_AddQuest(909, 4, 4, 7882, 100, {[2314] = 3}) -- Carnival Jerkins QuestID: 7882
		REP_AddQuest(909, 4, 4, 7883, 100, {[5739] = 3}) -- The World's Largest Gnome! QuestID: 7883
		REP_AddQuest(909, 4, 4, 7884, 100, {[8185] = 1}) -- Crocolisk Boy and the Bearded Murloc QuestID: 7884
		REP_AddQuest(909, 4, 4, 7885, 100, {[15564] = 8}) -- Armor Kits QuestID: 7885
		REP_AddQuest(909, 4, 4, 7889, 100, {[3240] = 10}) -- Coarse Weightstone QuestID: 7889
		REP_AddQuest(909, 4, 4, 7890, 100, {[3486] = 7}) -- Heavy Grinding Stone QuestID: 7890
		REP_AddQuest(909, 4, 4, 7891, 100, {[3835] = 3}) -- Green Iron Bracers QuestID: 7891
		REP_AddQuest(909, 4, 4, 7892, 100, {[7945] = 1}) -- Big Black Mace QuestID: 7892
		REP_AddQuest(909, 4, 4, 7893, 100, {[12644] = 8}) -- Rituals of Strength QuestID: 7893
		REP_AddQuest(909, 4, 4, 7894, 100, {[4363] = 5}) -- Copper Modulator QuestID: 7894
		REP_AddQuest(909, 4, 4, 7895, 100, {[4375] = 7}) -- Whirring Bronze Gizmo QuestID: 7895
		REP_AddQuest(909, 4, 4, 7896, 100, {[9313] = 36}) -- Green Fireworks QuestID: 7896
		REP_AddQuest(909, 4, 4, 7897, 100, {[11590] = 6}) -- Mechanical Repair Kits QuestID: 7897
		REP_AddQuest(909, 4, 4, 7898, 100, {[15994] = 6}) -- Thorium Widget QuestID: 7898
		REP_AddQuest(909, 4, 4, 7899, 100, {[5134] = 5}) -- Small Furry Paws QuestID: 7899
		REP_AddQuest(909, 4, 4, 7900, 100, {[11407] = 5}) -- Torn Bear Pelts QuestID: 7900
		REP_AddQuest(909, 4, 4, 7901, 100, {[4582] = 5}) -- Soft Bushy Tails QuestID: 7901
		REP_AddQuest(909, 4, 4, 7902, 100, {[5117] = 5}) -- Vibrant Plumes QuestID: 7902
		REP_AddQuest(909, 4, 4, 7903, 100, {[11404] = 10}) -- Evil Bat Eyes QuestID: 7903
		REP_AddQuest(909, 4, 4, 8222, 100, {[19933] = 10}) -- Glowing Scorpid Blood QuestID: 8222
    
		------ Darkmoon Faire Card decks
		REP_AddQuest(909, 4, 8, 7929, 150, {[19267] = 1}) -- Darkmoon Elementals Deck QuestID: 7929
		REP_AddQuest(909, 4, 8, 7907, 150, {[19228] = 1}) -- Darkmoon Beast Deck QuestID: 7907
		REP_AddQuest(909, 4, 8, 7928, 150, {[19257] = 1}) -- Darkmoon Warlords Deck QuestID: 7928
		REP_AddQuest(909, 4, 8, 7927, 150, {[19277] = 1}) -- Darkmoon Portals Deck QuestID: 7927

    if ReputationGuide.ShowClassicSODPhaseThree then
      REP_AddQuest(909, 4, 8, 82055, 150, {[221289] = 1}) -- Darkmoon Dunes Deck QuestID: 82055
      REP_AddQuest(909, 4, 8, 82058, 150, {[221272] = 1}) -- Darkmoon Wilds Deck QuestID: 82058
      REP_AddQuest(909, 4, 8, 82057, 150, {[221280] = 1}) -- Darkmoon Plagues Deck QuestID: 82057
      REP_AddQuest(909, 4, 8, 82056, 150, {[221299] = 1}) -- Darkmoon Nightmares Deck QuestID: 82056
    end

		------ Darkmoon Faire Fortunes
		REP_AddQuest(909, 4, 8, 7937, 50, {[19423] = 1}) -- Your Fortune Awaits You... Quest ID: 7937
    REP_AddQuest(909, 4, 8, 7938, 50, {[19424] = 1}) -- Your Fortune Awaits You... Quest ID: 7938
		REP_AddQuest(909, 4, 8, 7944, 50, {[19443] = 1}) -- Your Fortune Awaits You... Quest ID: 7944
		REP_AddQuest(909, 4, 8, 7945, 50, {[19452] = 1}) -- Your Fortune Awaits You... Quest ID: 7945
	else
		if (not ReputationGuide.AfterWotlk) then
			REP_AddQuest(909, 4, 4, 7881, 250, {[2309] = 3}) -- Carnival Boots QuestID: 7881
			REP_AddQuest(909, 4, 4, 7882, 250, {[2314] = 3}) -- Carnival Jerkins QuestID: 7882
			REP_AddQuest(909, 4, 4, 7883, 250, {[5739] = 3}) -- The World's Largest Gnome! QuestID: 7883
			REP_AddQuest(909, 4, 4, 7884, 250, {[8185] = 1}) -- Crocolisk Boy and the Bearded Murloc QuestID: 7884
			REP_AddQuest(909, 4, 4, 7885, 250, {[15564] = 8}) -- Armor Kits QuestID: 7885
			REP_AddQuest(909, 4, 4, 7889, 250, {[3240] = 10}) -- Coarse Weightstone QuestID: 7889
			REP_AddQuest(909, 4, 4, 7890, 250, {[3486] = 7}) -- Heavy Grinding Stone QuestID: 7890
			REP_AddQuest(909, 4, 4, 7891, 250, {[3835] = 3}) -- Green Iron Bracers QuestID: 7891
			REP_AddQuest(909, 4, 4, 7892, 250, {[7945] = 1}) -- Big Black Mace QuestID: 7892
			REP_AddQuest(909, 4, 4, 7893, 250, {[12644] = 8}) -- Rituals of Strength QuestID: 7893
			REP_AddQuest(909, 4, 4, 7894, 250, {[4363] = 5}) -- Copper Modulator QuestID: 7894
			REP_AddQuest(909, 4, 4, 7895, 250, {[4375] = 7}) -- Whirring Bronze Gizmo QuestID: 7895
			REP_AddQuest(909, 4, 4, 7896, 250, {[9313] = 36}) -- Green Fireworks QuestID: 7896
			REP_AddQuest(909, 4, 4, 7897, 250, {[11590] = 6}) -- Mechanical Repair Kits QuestID: 7897
			REP_AddQuest(909, 4, 4, 7898, 250, {[15994] = 6}) -- Thorium Widget QuestID: 7898
			REP_AddQuest(909, 4, 4, 7899, 250, {[5134] = 5}) -- Small Furry Paws QuestID: 7899
			REP_AddQuest(909, 4, 4, 7900, 250, {[11407] = 5}) -- Torn Bear Pelts QuestID: 7900
			REP_AddQuest(909, 4, 4, 7901, 250, {[4582] = 5}) -- Soft Bushy Tails QuestID: 7901
			REP_AddQuest(909, 4, 4, 7902, 250, {[5117] = 5}) -- Vibrant Plumes QuestID: 7902
			REP_AddQuest(909, 4, 4, 7903, 250, {[11404] = 10}) -- Evil Bat Eyes QuestID: 7903
			REP_AddQuest(909, 4, 4, 8222, 250, {[19933] = 10}) -- Glowing Scorpid Blood QuestID: 8222
		else
			REP_AddQuest(909, 1, 8, 29443, 250, {[71635] = 1}) -- A Curious Crystal QuestID: 29443
			REP_AddQuest(909, 1, 8, 29446, 250, {[71638] = 1}) -- A Wondrous Weapon QuestID: 29446
			REP_AddQuest(909, 1, 8, 29456, 250, {[71951] = 1}) -- A Captured Banner QuestID: 29456
			REP_AddQuest(909, 1, 8, 29444, 250, {[71636] = 1}) -- An Exotic Egg QuestID: 29444
			REP_AddQuest(909, 1, 8, 29445, 250, {[71637] = 1}) -- An Intriguing Grimoire QuestID: 29445
			REP_AddQuest(909, 1, 8, 29458, 250, {[71953] = 1}) -- The Captured Journal QuestID: 29458
			REP_AddQuest(909, 1, 8, 29457, 250, {[71952] = 1}) -- The Enemy's Insignia QuestID: 29457
			REP_AddQuest(909, 1, 8, 29451, 250, {[71715] = 1}) -- The Master Strategist QuestID: 29451
			REP_AddQuest(909, 1, 8, 29464, 250, {[71716] = 1}) -- Tools of Divination QuestID: 29464
			------ Darkmoon Faire Games
			REP_AddQuest(909, 1, 8, 29463, 250) -- It's Hammer Time QuestID: 29463
			REP_AddQuest(909, 1, 8, 29438, 250) -- He Shoots, He Scores! QuestID: 29438
			REP_AddQuest(909, 1, 8, 29455, 250) -- Target: Turtle QuestID: 29455
			REP_AddQuest(909, 1, 8, 29436, 250) -- The Humanoid Cannonball QuestID: 29436
			REP_AddQuest(909, 1, 8, 29434, 250) -- Tonk Commander QuestID: 29434
			REP_AddQuest(909, 1, 8, 29433, 250) -- Test Your Strength QuestID: 29433
			-- REP_AddQuest(909, 1, 8, 29761, 250) -- Master Pit Fighter QuestID: 29761 (TODO: check if quest gives rep, all sources atm say it doesn't.)
      if ReputationGuide.AfterMoP then
        REP_AddQuest(909, 1, 8, 37910, 250) -- The Real Race QuestID: 37910
        REP_AddQuest(909, 1, 8, 36481, 250) -- Firebird's Challenge QuestID: 36481
      end
      if ReputationGuide.AfterBfA then
        REP_AddQuest(909, 1, 8, 64783, 250) -- Dance Dance Darkmoon QuestID: 64783
      end
			------ Main profesion
			REP_AddQuest(909, 1, 8, 29514, 250, nil, ReputationGuide.LIMIT_TYPE_Herb) -- Herbs for Healing QuestID: 29514
			REP_AddQuest(909, 1, 8, 29519, 250, nil, ReputationGuide.LIMIT_TYPE_Skin) -- Tan My Hide QuestID: 29519
			REP_AddQuest(909, 1, 8, 29518, 250, nil, ReputationGuide.LIMIT_TYPE_Mine) -- Rearm, Reuse, Recycle QuestID: 29518
			REP_AddQuest(909, 1, 8, 29511, 250, nil, ReputationGuide.LIMIT_TYPE_Engi) -- Talkin' Tonks QuestID: 29511
			REP_AddQuest(909, 1, 8, 29506, 250, nil, ReputationGuide.LIMIT_TYPE_Alch) -- A Fizzy Fusion QuestID: 29506
			REP_AddQuest(909, 1, 8, 29508, 250, nil, ReputationGuide.LIMIT_TYPE_Blac) -- Baby Needs Two Pair of Shoes QuestID: 29508
			REP_AddQuest(909, 1, 8, 29520, 250, nil, ReputationGuide.LIMIT_TYPE_Tail) -- Banners, Banners Everywhere! QuestID: 29520
			REP_AddQuest(909, 1, 8, 29517, 250, nil, ReputationGuide.LIMIT_TYPE_Leat) -- Eyes on the Prizes QuestID: 29517
			REP_AddQuest(909, 1, 8, 29510, 250, nil, ReputationGuide.LIMIT_TYPE_Ench) -- Putting Trash to Good Use QuestID: 29510
			REP_AddQuest(909, 1, 8, 29516, 250, nil, ReputationGuide.LIMIT_TYPE_Jewel) -- Keeping the Faire Sparkling QuestID: 29516
			REP_AddQuest(909, 1, 8, 29515, 250, nil, ReputationGuide.LIMIT_TYPE_Incr) -- Writing the Future QuestID: 29515
			------ Secondary profesion
			REP_AddQuest(909, 1, 8, 29507, 250, nil, ReputationGuide.LIMIT_TYPE_Arch) -- Fun for the Little Ones QuestID: 29507
			REP_AddQuest(909, 1, 8, 29509, 250, nil, ReputationGuide.LIMIT_TYPE_Cook) -- Putting the Crunch in the Frog QuestID: 29509
			REP_AddQuest(909, 1, 8, 29513, 250, nil, ReputationGuide.LIMIT_TYPE_Fish) -- Spoilin' for Salty Sea Dogs QuestID: 29513
			if not ReputationGuide.ShowBfAPhaseOne then
				REP_AddQuest(909, 1, 8, 29512, 250, nil, ReputationGuide.LIMIT_TYPE_Aid) -- Putting the Carnies Back Together Again QuestID: 29512
			end
		end

		------ Darkmoon Faire Card decks
		REP_AddQuest(909, 4, 8, 7929, 350, {[19267] = 1}) -- Darkmoon Elementals Deck QuestID: 7929
		REP_AddQuest(909, 4, 8, 7907, 350, {[19228] = 1}) -- Darkmoon Beast Deck QuestID: 7907
		REP_AddQuest(909, 4, 8, 7928, 350, {[19257] = 1}) -- Darkmoon Warlords Deck QuestID: 7928
		REP_AddQuest(909, 4, 8, 7927, 350, {[19277] = 1}) -- Darkmoon Portals Deck QuestID: 7927
		
		if ReputationGuide.ShowTBCPhaseOne then
			REP_AddQuest(909, 4, 8, 10940, 350, {[31907] = 1}) -- Darkmoon Furies Deck QuestID: 10940
			REP_AddQuest(909, 4, 8, 10941, 350, {[31914] = 1}) -- Darkmoon Lunacy Deck QuestID: 10941
			REP_AddQuest(909, 4, 8, 10939, 350, {[31891] = 1}) -- Darkmoon Storms Deck QuestID: 10939
			REP_AddQuest(909, 4, 8, 10938, 350, {[31890] = 1}) -- Darkmoon Blessings Deck QuestID: 10938
		end
		
		if ReputationGuide.ShowWotlkPhaseOne then
			REP_AddQuest(909, 4, 8, 12517, 25, {[43039] = 1}) -- Rogues Deck QuestID: 12517
			REP_AddQuest(909, 4, 8, 12518, 25, {[44184] = 1}) -- Mages Deck QuestID: 12518
			REP_AddQuest(909, 4, 8, 12798, 25, {[42922] = 1}) -- Swords Deck QuestID: 12798
			REP_AddQuest(909, 4, 8, 13311, 25, {[44185] = 1}) -- Demons Deck QuestID: 13311
			REP_AddQuest(909, 4, 8, 13324, 350, {[44259] = 1}) -- Darkmoon Prisms Deck QuestID: 13324
			REP_AddQuest(909, 4, 8, 13325, 350, {[44276] = 1}) -- Darkmoon Chaos Deck QuestID: 13325
			REP_AddQuest(909, 4, 8, 13326, 350, {[44326] = 1}) -- Darkmoon Nobles Deck QuestID: 13326
			REP_AddQuest(909, 4, 8, 13327, 350, {[44294] = 1}) -- Darkmoon Undeath Deck QuestID: 13327
		end
		
		if ReputationGuide.ShowCataPhaseOne then
			REP_AddQuest(909, 4, 8, 27664, 350, {[62021] = 1}) -- Darkmoon Volcanic Deck QuestID: 27664
			REP_AddQuest(909, 4, 8, 27665, 350, {[62045] = 1}) -- Darkmoon Hurricane Deck QuestID: 27665
			REP_AddQuest(909, 4, 8, 27666, 350, {[62044] = 1}) -- Darkmoon Tsunami Deck QuestID: 27666
			REP_AddQuest(909, 4, 8, 27667, 350, {[62046] = 1}) -- Darkmoon Earthquake Deck QuestID: 27667
		end
		
		if ReputationGuide.ShowMoPPhaseOne then
			REP_AddQuest(909, 4, 8, 30449, 350, {[79325] = 1}) -- Darkmoon Crane Deck QuestID: 30449
			REP_AddQuest(909, 4, 8, 30450, 350, {[79324] = 1}) -- Darkmoon Ox Deck QuestID: 30450
			REP_AddQuest(909, 4, 8, 30451, 350, {[79326] = 1}) -- Darkmoon Serpent Deck QuestID: 30451
			REP_AddQuest(909, 4, 8, 30452, 350, {[79323] = 1}) -- Darkmoon Tiger Deck QuestID: 30452
		end

		------ Darkmoon Faire Fortunes
		REP_AddQuest(909, 4, 8, 7937, 75, {[19423] = 1}) -- Your Fortune Awaits You... Quest ID: 7937
    if not ReputationGuide.AfterWotlk then
      REP_AddQuest(909, 4, 8, 7938, 75, {[19424] = 1}) -- Your Fortune Awaits You... Quest ID: 7938
    end
		REP_AddQuest(909, 4, 8, 7944, 75, {[19443] = 1}) -- Your Fortune Awaits You... Quest ID: 7944
		REP_AddQuest(909, 4, 8, 7945, 75, {[19452] = 1}) -- Your Fortune Awaits You... Quest ID: 7945
	end

	---------------------------
	-- Ravenholdt 349 --
	---------------------------
	---- Mobs
	if (not ReputationGuide.AfterWotlk) then
		REP_AddMob(349, 4, 6, REP_TXT.syndicateMobs, 5, zone.Hillsbrad_Foothills)
	else
		REP_AddMob(349, 4, 6, REP_TXT.syndicateMobs, 5, zone.Arathi_Highlands)
	end
	---- Quests
	if(ReputationGuide.IsRogue and not ReputationGuide.AfterWotlk) then
		if ReputationGuide.IsClassic then
			REP_AddQuest(349, 4, 4, 6701, 100, {[17124] = 1})
		else
			REP_AddQuest(349, 4, 4, 6701, 250, {[17124] = 1})
		end
	end
	REP_AddQuest(349, 4, 8, 8249, 75, {[16885] = 5})

	---------------------------
	-- Syndicate 70 --
	---------------------------
	---- Mobs
	REP_AddMob(70, 1, 4, "Myrokos Silentform", 25, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Winstone Wolfe", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Lord Jorach Ravenholdt", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Fahrad", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Zan Shivsproket", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Smudge Thunderwood", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Simone Cantrell", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Master Kang", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Carlo Aurelius", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Ravenholdt Assassin", 5, zone.Hillsbrad_Foothills)
	REP_AddMob(70, 1, 4, "Ravenholdt Guard", 5, zone.Hillsbrad_Foothills)

	---------------------------
	-- Thorium Brotherhood 59 --
	---------------------------
  ---- Quests
  if (ReputationGuide.IsClassic) then
    if ReputationGuide.ShowClassicSODPhaseFour then
      REP_AddQuest(59, 4, 8, 84355, 200) -- More Like Lame-bringers! QuestID: 84355
      REP_AddQuest(59, 4, 8, 84356, 150) -- Oh, Shiny! QuestID: 84356
      REP_AddQuest(59, 4, 8, 84349, 200) -- Priority Target: Duke Searbrand QuestID: 84349
      REP_AddQuest(59, 4, 8, 84348, 200) -- Priority Target: Duke Tectonis QuestID: 84348
      REP_AddQuest(59, 4, 8, 84359, 200) -- Sleepless Nights QuestID: 84359
      REP_AddQuest(59, 4, 8, 84351, 300) -- Work Smarter, Not Harder QuestID: 84351
      REP_AddQuest(59, 4, 8, 84350, 200) -- Grinding Them Down QuestID: 84350
      REP_AddQuest(59, 4, 8, 84360, 200) -- Firefighting QuestID: 84360
      REP_AddQuest(59, 4, 8, 84372, 200) -- Lava Diving QuestID: 84372
    end
    REP_AddQuest(59, 6, 8, 6642, 50, {[11370] = 10}) -- Favor Amongst the Brotherhood, Dark Iron Ore QuestID: 6642
    REP_AddQuest(59, 6, 8, 6645, 150, {[17012] = 2}) -- Favor Amongst the Brotherhood, Core Leather QuestID: 6645
    REP_AddQuest(59, 6, 8, 6646, 200, {[11382] = 1}) -- Favor Amongst the Brotherhood, Blood of the Mountain QuestID: 6646
    REP_AddQuest(59, 6, 8, 6643, 200, {[17010] = 1}) -- Favor Amongst the Brotherhood, Fiery Core QuestID: 6643
    REP_AddQuest(59, 6, 8, 6644, 200, {[17011] = 1}) -- Favor Amongst the Brotherhood, Lava Core QuestID: 6644
  else
    if (not ReputationGuide.AfterWotlk) then
      REP_AddQuest(59, 6, 8, 6642, 75, {[11370] = 10}) -- Favor Amongst the Brotherhood, Dark Iron Ore QuestID: 6642
			REP_AddQuest(59, 6, 8, 6645, 350, {[17012] = 2}) -- Favor Amongst the Brotherhood, Core Leather QuestID: 6645
			REP_AddQuest(59, 6, 8, 6646, 500, {[11382] = 1}) -- Favor Amongst the Brotherhood, Blood of the Mountain QuestID: 6646
			REP_AddQuest(59, 6, 8, 6643, 500, {[17010] = 1}) -- Favor Amongst the Brotherhood, Fiery Core QuestID: 6643
			REP_AddQuest(59, 6, 8, 6644, 500, {[17011] = 1}) -- Favor Amongst the Brotherhood, Lava Core QuestID: 6644
    else
      REP_AddQuest(59, 4, 8, 6642, 1200, {[11370] = 10}) -- Favor Amongst the Brotherhood, Dark Iron Ore QuestID: 6642
      REP_AddQuest(59, 4, 8, 6645, 1400, {[17012] = 2}) -- Favor Amongst the Brotherhood, Core Leather QuestID: 6645
      REP_AddQuest(59, 4, 8, 6646, 2000, {[11382] = 1}) -- Favor Amongst the Brotherhood, Blood of the Mountain QuestID: 6646
      REP_AddQuest(59, 4, 8, 6643, 2000, {[17010] = 1}) -- Favor Amongst the Brotherhood, Fiery Core QuestID: 6643
      REP_AddQuest(59, 4, 8, 6644, 2000, {[17011] = 1}) -- Favor Amongst the Brotherhood, Lava Core QuestID: 6644
    end
  end

  if (not ReputationGuide.AfterWotlk) then
    if (not ReputationGuide.AfterTBC) then
      REP_AddQuest(59, 4, 4, 7736, 25, {[18944] = 2, [3356] = 4, [3857] = 1}) -- Restoring Fiery Flux Supplies via Kingsblood QuestID: 7736
      REP_AddQuest(59, 4, 4, 8241, 25, {[18944] = 2, [3575] = 4, [3857] = 1}) -- Restoring Fiery Flux Supplies via Iron QuestID: 8241
      REP_AddQuest(59, 4, 4, 8242, 25, {[18944] = 2, [4234] = 10, [3857] = 1}) -- Restoring Fiery Flux Supplies via Heavy Leather QuestID: 8242
      REP_AddQuest(59, 5, 5, 7737, 25, {[18945] = 4}) -- Gaining Acceptance QuestID 7737
    else
      REP_AddQuest(59, 5, 5, 13662, 25, {[18945] = 4}) -- Gaining Acceptance QuestID 13662
      REP_AddQuest(59, 5, 5, 7737, 625, {[18945] = 100}) -- Gaining Even More Acceptance QuestID: 7737
    end
  else
    REP_AddQuest(59, 7, 7, 13662, 60, {[18945] = 4}) -- Gaining Acceptance QuestID 13662
    REP_AddQuest(59, 7, 7, 7737, 1500, {[18945] = 100}) -- Gaining Even More Acceptance QuestID: 7737
  end

	---------------------------
	-- Timbermaw Hold 576 --
	---------------------------
	if (ReputationGuide.IsClassic) then
		---- Quests
		REP_AddQuest(576, 2, 8, 8467, 50, {[21377] = 5})
		REP_AddQuest(576, 2, 8, 8466, 50, {[21377] = 5})
		REP_AddQuest(576, 2, 8, 8469, 50, {[21383] = 5})
		---- Mobs
		REP_AddMob(576, 2, 6, "Deadwood Avenger, Den Watcher, Shaman, Gardener, Pathfinder & Warrior", 5, zone.Felwood)
		REP_AddMob(576, 2, 6, "Winterfell Runner, Den Watcher, Shaman, Pathfinder, Totemic,  & Ursa", 5, zone.Winterspring)
		REP_AddMob(576, 2, 8, "Chieftain Bloodmaw", 15, zone.Felwood)
		REP_AddMob(576, 2, 8, "Overlord Ror", 15, zone.Felwood)
		REP_AddMob(576, 2, 8, "Ragepaw (Rare)", 50, zone.Felwood)
		REP_AddMob(576, 2, 8, "High Chief Winterfall", 20, zone.Winterspring)
		REP_AddMob(576, 2, 8, "Grizzle Snowpaw (Rare)", 50, zone.Winterspring)
  end
  if (ReputationGuide.IsTBC) then
    ---- Quests
    REP_AddQuest(576, 2, 8, 8467, 75, {[21377] = 5})
    REP_AddQuest(576, 2, 8, 8466, 75, {[21377] = 5})
    REP_AddQuest(576, 2, 8, 8469, 75, {[21383] = 5})
    ---- Mobs
    REP_AddMob(576, 2, 6, "Deadwood Avenger, Den Watcher, Shaman, Gardener, Pathfinder & Warrior", 10, zone.Felwood)
    REP_AddMob(576, 2, 6, "Winterfell Runner, Den Watcher, Shaman, Pathfinder, Totemic,  & Ursa", 10, zone.Winterspring)
    REP_AddMob(576, 2, 8, "Chieftain Bloodmaw", 30, zone.Felwood)
    REP_AddMob(576, 2, 8, "Overlord Ror", 30, zone.Felwood)
    REP_AddMob(576, 2, 8, "Ragepaw (Rare)", 50, zone.Felwood)
    REP_AddMob(576, 2, 8, "High Chief Winterfall", 20, zone.Winterspring)
    REP_AddMob(576, 2, 8, "Grizzle Snowpaw (Rare)", 50, zone.Winterspring)
  end
  if (ReputationGuide.AfterTBC) then
    if (not ReputationGuide.AfterWotlk) then
      ---- Quests
      REP_AddQuest(576, 2, 8, 8467, 300, {[21377] = 5})
      REP_AddQuest(576, 2, 8, 8466, 300, {[21377] = 5})
      REP_AddQuest(576, 2, 8, 8469, 300, {[21383] = 5})
    else
      ---- Quests
      REP_AddQuest(576, 2, 8, 28395, 2000, {[21377] = 5})
      REP_AddQuest(576, 2, 8, 28396, 2000, {[21377] = 5})
      REP_AddQuest(576, 2, 8, 28523, 2000, {[21383] = 5})
    end
    ---- Mobs
    REP_AddMob(576, 2, 6, "Deadwood Avenger, Den Watcher, Shaman, Gardener, Pathfinder & Warrior", 20, zone.Felwood)
    REP_AddMob(576, 2, 6, "Winterfell Runner, Den Watcher, Shaman, Pathfinder, Totemic,  & Ursa", 20, zone.Winterspring)
    REP_AddMob(576, 2, 8, "Chieftain Bloodmaw", 60, zone.Felwood)
    REP_AddMob(576, 2, 8, "Overlord Ror", 60, zone.Felwood)
    REP_AddMob(576, 2, 8, "Ragepaw (Rare)", 100, zone.Felwood)
    REP_AddMob(576, 2, 8, "High Chief Winterfall", 40, zone.Winterspring)
    REP_AddMob(576, 2, 8, "Grizzle Snowpaw (Rare)", 100, zone.Winterspring)
  end

	---------------------------
	-- Brood of Nozdormu 910 --
	---------------------------
	---- Mobs
	REP_AddMob(910, 1, 4, "Anubisath Defender", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Anubisath Sentinel", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Obsidian Eradicator", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Qiraj Lasher", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Vekniss Hive Crawler", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Vekniss Soldier", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Vekniss Stinger", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Vekniss Warrior", 100, zone.Temple_of_AhnQiraj)
	REP_AddMob(910, 1, 4, "Vekniss Wasp", 100, zone.Temple_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Most Bosses", 50, zone.Ruins_of_AhnQiraj)
	REP_AddMob(910, 1, 8, "Ossirian", 100, zone.Ruins_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Battleguard Sartura", 500, zone.Temple_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Fankriss the Unyielding", 500, zone.Temple_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Princess Huhuran", 500, zone.Temple_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Twin Emperors", 200, zone.Temple_of_AhnQiraj)
  REP_AddMob(910, 1, 8, "Ouro", 500, zone.Temple_of_AhnQiraj)  
	REP_AddMob(910, 1, 8, "Cthun", 2500, zone.Temple_of_AhnQiraj)
	---- Quests
	REP_AddQuest(910, 1, 8, "Mortal Champions", 500, {[21229] = 1}) -- Qiraji Lord's Insignia QuestID: 8579
	REP_AddQuest(910, 1, 8, "Secrets of the Qiraji", 1000, {[21230] = 1}) -- Ancient Qiraji Artifact

	---------------------------
	-- Cenarion Circle 609 --
	---------------------------
  if (ReputationGuide.ShowClassicPhaseFive) then
    ---- Instances
    REP_AddInstance(609, 4, 8, zone.Ruins_of_AhnQiraj, 3000)
    REP_AddInstance(609, 4, 8, zone.Temple_of_AhnQiraj, 1200)
  end
	---- General
	REP_AddGeneral(609, 4, 8, "Silithyst Geyser", 10, "Silithyst Geyser", "Turn in the Silithyst Geyser at your faction's camp.")  
  if (ReputationGuide.IsClassic) then
    ---- Quests
		REP_AddQuest(609, 4, 8, 8319, 100, {[20404] = 10}) -- Encrypted Twilight Texts QuestID: 8319
		REP_AddQuest(609, 4, 8, "Mortal Champions", 100, {[21229] = 1}) -- Mortal Champions QuestID: 8579
    ---- Mobs
	  REP_AddMob(609, 4, 5, "Any Twilight cultist mobs", 1, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Flamereaver", 1, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Keeper", 1, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Lord Everun", 5, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Prophet", 5, zone.Silithus)
	else
    ---- Quests
		REP_AddQuest(609, 4, 8, 8319, 500, {[20404] = 10}) -- Encrypted Twilight Texts QuestID: 8319
		REP_AddQuest(609, 4, 8, "Mortal Champions", 250, {[21229] = 1}) -- Mortal Champions QuestID: 8579
    ---- Mobs
    REP_AddMob(609, 4, 5, "Any Twilight cultist mobs", 10, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Flamereaver", 10, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Keeper", 10, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Lord Everun", 10, zone.Silithus)
    REP_AddMob(609, 4, 6, "Twilight Prophet", 30, zone.Silithus)
	end
  if (not ReputationGuide.AfterWotlk) then
    ---- Quests
    if ReputationGuide.IsClassic then
      REP_AddQuest(609, 4, 8, 8362, 50, {[20513] = 3}) -- Abyssal Crests QuestID: 8362
      REP_AddQuest(609, 5, 8, 8363, 100, {[20514] = 3}) -- Abyssal Signets QuestID: 8363
      REP_AddQuest(609, 7, 8, 8364, 150, {[20515] = 3}) -- Abyssal Scepters QuestID: 8364
    else
      REP_AddQuest(609, 4, 8, 8362, 150, {[20513] = 3}) -- Abyssal Crests QuestID: 8362
      if ReputationGuide.IsTBC then
        REP_AddQuest(609, 5, 8, 8363, 250, {[20514] = 3}) -- Abyssal Signets QuestID: 8363
        REP_AddQuest(609, 7, 8, 8364, 350, {[20515] = 3}) -- Abyssal Scepters QuestID: 8364
      end
      if ReputationGuide.IsWotlk then
        REP_AddQuest(609, 5, 8, 8363, 500, {[20514] = 3}) -- Abyssal Signets QuestID: 8363
        REP_AddQuest(609, 7, 8, 8364, 700, {[20515] = 3}) -- Abyssal Scepters QuestID: 8364
      end
    end
    ---- Mobs
    REP_AddMob(609, 4, 8, "Abyssal Templars (lesser windstones)", 5, zone.Silithus)
    REP_AddMob(609, 4, 8, "Abyssal Dukes (windstones)", 25, zone.Silithus)
    REP_AddMob(609, 4, 8, "Abyssal Lords (greater windstones)", 50, zone.Silithus)
  end

	---------------------------
	-- Hydraxian Waterlords 749 --
	---------------------------
  ---- Instances
	REP_AddInstance(749, 4, 7, zone.Molten_Core, 1050)
	REP_AddInstance(749, 8, 8, zone.Molten_Core, 350)
	---- Mobs
	REP_AddMob(749, 4, 5, "Desert Rumbler", 5, zone.Silithus)
  REP_AddMob(749, 4, 5, "Dust Stormer", 5, zone.Silithus)
  REP_AddMob(749, 4, 5, "Cyclone Warrior", 5, zone.Silithus)
  REP_AddMob(749, 4, 5, "Sand Skitterer", 5, zone.Silithus)
	REP_AddMob(749, 4, 6, "Huricanian (Rare)", 25, zone.Silithus)
  REP_AddMob(749, 4, 5, "Greater Obsidian Elemental", 5, zone.Burning_Steppes)
	REP_AddMob(749, 4, 6, "Lord Incendius", 15, zone.Blackrock_Depths)
	REP_AddMob(749, 4, 6, "Pyroguard Emberseer", 50, zone.Blackrock_Spire)
	REP_AddMob(749, 4, 6, "Molten Core Trash", 20, zone.Molten_Core)
	REP_AddMob(749, 4, 6, "Molten Destroyer & Lava Pack", 40, zone.Molten_Core)
  if ReputationGuide.ShowClassicSODPhaseFour then
    REP_AddMob(749, 4, 6, "Duke Searbrand", 100, zone.Searing_Gorge)
    REP_AddMob(749, 4, 5, "Duke Tectonis", 5, zone.Searing_Gorge)
    REP_AddMob(749, 4, 5, "Obsidian Surger", 5, zone.Searing_Gorge)
    REP_AddMob(749, 4, 5, "Obsidian Reaver", 5, zone.Searing_Gorge)
    REP_AddMob(749, 4, 5, "Greater Lava Spider", 5, zone.Searing_Gorge)
    REP_AddMob(749, 4, 5, "Infernus Siege Giant", 20, zone.Searing_Gorge)
    REP_AddMob(749, 4, 8, "Firesworn (Elite)", 50, zone.Burning_Steppes)
    ---- Quests
    REP_AddQuest(749, 4, 8, 84355, 200) -- More Like Lame-bringers! QuestID: 84355
    REP_AddQuest(749, 4, 8, 84349, 200) -- Priority Target: Duke Searbrand QuestID: 84349
    REP_AddQuest(749, 4, 8, 84348, 200) -- Priority Target: Duke Tectonis QuestID: 84348
    REP_AddQuest(749, 4, 8, 84359, 150) -- Sleepless Nights QuestID: 84359
    REP_AddQuest(749, 4, 8, 84351, 150) -- Work Smarter, Not Harder QuestID: 84351
    REP_AddQuest(749, 4, 8, 84350, 150) -- Grinding Them Down QuestID: 84350
    REP_AddQuest(749, 4, 8, 84360, 150) -- Firefighting QuestID: 84360
    REP_AddQuest(749, 4, 8, 84372, 150) -- Lava Diving QuestID: 84372
  end

	if (not ReputationGuide.AfterWotlk) then
		---------------------------
		-- Shen'dralar 809 --
		---------------------------
		---- Quests
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(809, 4, 8, 7483, 200, {[18332] = 1, [18335] = 1, [14344] = 2, [12938] = 2}) -- Libram of Rapidity QuestID: 7483
			REP_AddQuest(809, 4, 8, 7484, 200, {[18333] = 1, [18335] = 1, [14344] = 4, [12753] = 2}) -- Libram of Focus QuestID: 7484
			REP_AddQuest(809, 4, 8, 7485, 200, {[18334] = 1, [18335] = 1, [14344] = 2, [12735] = 1}) -- Libram of Protection QuestID: 7485
		else
			REP_AddQuest(809, 4, 8, 7483, 500, {[18332] = 1, [18335] = 1, [14344] = 2, [12938] = 2}) -- Libram of Rapidity QuestID: 7483
			REP_AddQuest(809, 4, 8, 7484, 500, {[18333] = 1, [18335] = 1, [14344] = 4, [12753] = 2}) -- Libram of Focus QuestID: 7484
			REP_AddQuest(809, 4, 8, 7485, 500, {[18334] = 1, [18335] = 1, [14344] = 2, [12735] = 1}) -- Libram of Protection QuestID: 7485
		end
  end

  ---------------------------
  -- Zandalar Tribe 270 --
  ---------------------------
  if (not ReputationGuide.AfterWotlk) then
		---- Quests
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(270, 4, 8, 9210, 200, {[18330] = 1})
			REP_AddQuest(270, 4, 8, 9208, 200, {[18331] = 1})
			REP_AddQuest(270, 4, 8, 9209, 200, {[18329] = 1})
			-- REP_AddQuest(270, 4, 8, "A Bijou for Zanza", 150, nil, nil, false) -- A Bijou for Zanza QuestID: 8240
		else
			if (not ReputationGuide.AfterWotlk) then
				REP_AddQuest(270, 4, 8, 9210, 500, {[18330] = 1})
				REP_AddQuest(270, 4, 8, 9208, 500, {[18331] = 1})
				REP_AddQuest(270, 4, 8, 9209, 500, {[18329] = 1})
			end
			-- REP_AddQuest(270, 4, 8, "A Bijou for Zanza", 350, nil, nil, false) -- A Bijou for Zanza QuestID: 8240
		end
		REP_AddQuest(270, 4, 8, 8238, 25, {[19701] = 1, [19702] = 1, [19703] = 1})
		REP_AddQuest(270, 4, 8, 8239, 25, {[19704] = 1, [19705] = 1, [19706] = 1})
		REP_AddQuest(270, 4, 8, 8195, 25, {[19698] = 1, [19699] = 1, [19700] = 1})
		---- Items
		REP_AddItems(270, 4, 8, 50, {[19858] = 1})
		---- General
		REP_AddGeneral(270, 4, 8, "Destoy a Bijou at the Altar of Zanza", 75)
		---- Instances
		REP_AddInstance(270, 4, 8, "Zul'Gurub", 2750)
	else
    if ReputationGuide.ShowTheWarWithinPhaseOne then
      ---- Items
      -- REP_AddItems(270, 4, 8, 500, {[224570] = 1}) -- Double check if still available
    end
  end

  ---------------------------
	-- Gelkis Clan Centaur 92 --
	---------------------------
	if (ReputationGuide.AfterWotlk) then
		---- Quests (1 quest rewards exalted with both)
		REP_AddQuest(92, 1, 8, 14394, 100000) -- Death to Agogridon QuestID: 14394
	else
		---- Mobs
		REP_AddMob(92, 1, 4, "Warug's Bodyguard", 5)
		REP_AddMob(92, 1, 5, "Khan Jehn", 25)
		REP_AddMob(92, 1, 6, "Magram Bonepaw", 25)
		REP_AddMob(92, 1, 6, "Magram Scout", 20)
		REP_AddMob(92, 1, 6, "Magram Wrangler", 20)
		REP_AddMob(92, 1, 6, "Magram Windchaser", 20)
		REP_AddMob(92, 1, 6, "Magram Stormer", 20)
		REP_AddMob(92, 1, 6, "Magram Marauder", 20)
		REP_AddMob(92, 1, 6, "Magram Mauler", 20)
		REP_AddMob(92, 1, 6, "Magram Outrunner", 20)
		REP_AddMob(92, 1, 6, "Magram Pack Runner", 20)
	end

  ---------------------------
	-- Magram Clan Centaur 93 --
	---------------------------
	if (ReputationGuide.AfterWotlk) then
		---- Quests (1 quest rewards exalted with both)
		REP_AddQuest(93, 1, 8, 14394, 100000) -- Death to Agogridon QuestID: 14394
	else
		---- Mobs
		REP_AddMob(93, 1, 5, "Khan Shaka", 25)
		REP_AddMob(93, 1, 6, "Gelkis Mauler", 20)
		REP_AddMob(93, 1, 6, "Gelkis Marauder", 20)
		REP_AddMob(93, 1, 6, "Gelkis Rumbler", 20)
		REP_AddMob(93, 1, 6, "Gelkis Outrunner", 20)
		REP_AddMob(93, 1, 6, "Gelkis Stamper", 20)
		REP_AddMob(93, 1, 6, "Gelkis Windchaser", 20)
		REP_AddMob(93, 1, 6, "Gelkis Scout", 20)
		REP_AddMob(93, 1, 6, "Gelkis Earthcaller", 20)
	end

	if (ReputationGuide.IsAlliance) then
		---------------------------
		-- Alliance 469
		---------------------------
		---- Quests
		if (ReputationGuide.IsClassic) then
      REP_AddGeneral(469, 5, 8, "Complete any Elder quest during the Lunar Festival", 50, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
		else
      REP_AddGeneral(469, 5, 8, "Complete any Elder quest during the Lunar Festival", 75, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
		end

		---------------------------
		-- Aliance Cities --
		---------------------------
		---------------------------
		-- Stormwind 72 --
		---------------------------
		---- Quests
    if (not ReputationGuide.AfterWotlk) then
      if(ReputationGuide.IsClassic) then
        REP_AddQuest(72, 4, 8, 7796, 50, {[14047] = 20})
        REP_AddQuest(72, 4, 8, 8822, 75, {[21436] = 10})
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(72, 4, 8, 8814, 5, {[21436] = 1}) -- One Commendation Signet QuestID = 8814
          REP_AddQuest(72, 4, 8, 8822, 75, {[21436] = 10}) -- Ten Commendation Signet QuestID = 8822
        end

        -- REP_AddGeneral(72, 5, 8, "Complete any Elder quest during the Lunar Festival", 50, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
      else
        REP_AddQuest(72, 4, 8, 7796, 75, {[14047] = 20})
        -- REP_AddGeneral(72, 5, 8, "Complete any Elder quest during the Lunar Festival", 50, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
      end
      REP_AddQuest(72, 4, 8, 1423, 25, {[6172] = 1})
    else
      REP_AddQuest(72, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
      REP_AddQuest(72, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
      REP_AddQuest(72, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
      REP_AddQuest(72, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
    end  
		---- Quests (Spillover from Alterac Valley) TODO: Double check rep values
		REP_AddQuest(72, 4, 8, "Crystal Cluster", 18.75, {[17423] = 5}, nil, true, false, true) -- Crystal Cluster QuestID: 7386
	  REP_AddQuest(72, 4, 8, 6881, 2.5, {[17423] = 1}, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 6943, 10, {[17504] = 1}, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 6942, 10, {[17502] = 1}, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 6941, 10, {[17503] = 1}, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 7027, 2.5, nil, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 7026, 2.5, {[17643] = 1}, nil, true, false, true)
	  REP_AddQuest(72, 4, 8, 6781, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(72, 4, 8, 250, {[45718] = 1}) -- Stormwind Commendation Badge: 45718
			REP_AddItems(72, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(72, 5, 8, "Killing (grey level) mobs in instances while wearing the Stormwind tabard.", 3, "Killing (grey level) mobs in instances while wearing the Stormwind tabard.", "Killing (grey level) mobs in instances while wearing the Stormwind tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(72, 5, 8, "Killing (grey level) bosses in instances while wearing the Stormwind tabard.", 60, "Killing (grey level) bosses in instances while wearing the Stormwind tabard.", "Killing (grey level) bosses in instances while wearing the Stormwind tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(72, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Stormwind tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Stormwind tabard.", "Killing (green or higher level) mobs in instances while wearing the Stormwind tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Ironforge 47 --
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(47, 4, 8, 7806, 50, {[14047] = 20})
				REP_AddQuest(47, 4, 8, 8821, 75, {[21436] = 10})
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(47, 4, 8, 8813, 5, {[21436] = 1}) -- One Commendation Signet QuestID = 8813
          REP_AddQuest(47, 4, 8, 8821, 75, {[21436] = 10}) -- Ten Commendation Signet QuestID = 8821
        end
			else
				REP_AddQuest(47, 4, 8, 7806, 75, {[14047] = 20})
			end
		else
			REP_AddQuest(47, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(47, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(47, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
			REP_AddQuest(47, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
		---- Quests (Spillover from Alterac Valley)
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(47, 4, 8, "Crystal Cluster", 50, {[17423] = 5}, nil, true, false, true) -- Crystal Cluster QuestID: 7386
		else
			REP_AddQuest(47, 4, 8, "Crystal Cluster", 75, {[17423] = 5}, nil, true, false, true) -- Crystal Cluster QuestID: 7386
		end
		REP_AddQuest(47, 4, 8, 6881, 10, {[17423] = 1}, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 6943, 10, {[17504] = 1}, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 6942, 10, {[17502] = 1}, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 6941, 10, {[17503] = 1}, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 7027, 10, nil, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 7026, 10, {[17643] = 1}, nil, true, false, true)
		REP_AddQuest(47, 4, 8, 6781, 10, {[17422] = 20}, nil, true, false, true)

		if (ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(47, 4, 8, 250, {[45717] = 1}) -- Ironforge Commendation Badge: 45717
			REP_AddItems(47, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(47, 5, 8, "Killing (grey level) mobs in instances while wearing the Ironforge tabard.", 3, "Killing (grey level) mobs in instances while wearing the Ironforge tabard.", "Killing (grey level) mobs in instances while wearing the Ironforge tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(47, 5, 8, "Killing (grey level) bosses in instances while wearing the Ironforge tabard.", 60, "Killing (grey level) bosses in instances while wearing the Ironforge tabard.", "Killing (grey level) bosses in instances while wearing the Ironforge tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(47, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Ironforge tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Ironforge tabard.", "Killing (green or higher level) mobs in instances while wearing the Ironforge tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Darnassus 69 --
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(69, 4, 8, 7801, 50, {[14047] = 20})
				REP_AddQuest(69, 4, 8, 8819, 75, {[21436] = 10})
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(69, 4, 8, 8811, 5, {[21436] = 1}) -- One Commendation Signet QuestID = 8811
          REP_AddQuest(69, 4, 8, 8819, 75, {[21436] = 10}) -- Ten Commendation Signet QuestID = 8819
        end
			else
				REP_AddQuest(69, 4, 8, 7801, 75, {[14047] = 20})
			end
		else
			REP_AddQuest(69, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(69, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(69, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
			REP_AddQuest(69, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
		---- Spillover from Alterac Valley
		REP_AddQuest(69, 4, 8, "Crystal Cluster", 18.75, {[17423] = 5}, nil, true, false, true) -- Crystal Cluster QuestID: 7386
		REP_AddQuest(69, 4, 8, 6881, 2.5, {[17423] = 1}, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 6943, 10, {[17504] = 1}, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 6942, 10, {[17502] = 1}, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 6941, 10, {[17503] = 1}, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 7027, 2.5, nil, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 7026, 2.5, {[17643] = 1}, nil, true, false, true)
		REP_AddQuest(69, 4, 8, 6781, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(69, 4, 8, 250, {[45714] = 1}) -- Darnassus Commendation Badge: 45714
			REP_AddItems(69, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(69, 5, 8, "Killing (grey level) mobs in instances while wearing the Darnassus tabard.", 3, "Killing (grey level) mobs in instances while wearing the Darnassus tabard.", "Killing (grey level) mobs in instances while wearing the Darnassus tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(69, 5, 8, "Killing (grey level) bosses in instances while wearing the Darnassus tabard.", 60, "Killing (grey level) bosses in instances while wearing the Darnassus tabard.", "Killing (grey level) bosses in instances while wearing the Darnassus tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(69, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Darnassus tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Darnassus tabard.", "Killing (green or higher level) mobs in instances while wearing the Darnassus tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Gnomeregan Exiles 54
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(54, 4, 8, 7812, 50, {[14047] = 20})
				REP_AddQuest(54, 4, 8, 8820, 75, {[21436] = 10})
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(54, 4, 8, 8812, 5, {[21436] = 1}) -- One Commendation Signet QuestID = 8812
          REP_AddQuest(54, 4, 8, 8820, 75, {[21436] = 10}) -- Ten Commendation Signet QuestID = 8820
        end
			else
				REP_AddQuest(54, 4, 8, 7812, 75, {[14047] = 20})
			end
		else
			REP_AddQuest(54,4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(54,4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
		---- Spillover from Alterac Valley
	  REP_AddQuest(54, 4, 8, "Crystal Cluster", 18.75, {[17423] = 5}, nil, true, false, true) -- Crystal Cluster QuestID: 7386
	  REP_AddQuest(54, 4, 8, 6881, 2.5, {[17423] = 1}, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 6943, 10, {[17504] = 1}, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 6942, 10, {[17502] = 1}, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 6941, 10, {[17503] = 1}, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 7027, 2.5, nil, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 7026, 2.5, {[17643] = 1}, nil, true, false, true)
	  REP_AddQuest(54, 4, 8, 6781, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(54, 4, 8, 250, {[45716] = 1}) -- Gnomeregan Commendation Badge: 45716
			REP_AddItems(54, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(54, 5, 8, "Killing (grey level) mobs in instances while wearing the Gnomeregan tabard.", 3, "Killing (grey level) mobs in instances while wearing the Gnomeregan tabard.", "Killing (grey level) mobs in instances while wearing the Gnomeregan tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(54, 5, 8, "Killing (grey level) bosses in instances while wearing the Gnomeregan tabard.", 60, "Killing (grey level) bosses in instances while wearing the Gnomeregan tabard.", "Killing (grey level) bosses in instances while wearing the Gnomeregan tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(54, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Gnomeregan tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Gnomeregan tabard.", "Killing (green or higher level) mobs in instances while wearing the Gnomeregan tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Alliance Forces
		---------------------------
		---------------------------
		-- Silverwing Sentinels (Warsong Gulch) 890
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterMoP) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(890, 4, 8, "Concerted Efforts", 100, {[20560] = 3, [20559] = 3, [20558] = 3}) -- Concerted Efforts QuestID: 8385
				REP_AddQuest(890, 4, 8, "Fight for Warsong Gulch", 50, {[20558] = 3}) -- Fight for Warsong Gulch QuestID: 8408 (and so many more...)
        if ReputationGuide.ShowClassicSODPhaseOne then
          REP_AddQuest(890, 4, 8, "Repelling Invaders", 1000, {["Warsong Outrider Mark"] = 1}) -- Repelling Invaders QuestID: 79090 (ItemID: 211814)
          REP_AddGeneral(890, 4, 7, "Killing elite mobs in either camp (Battle for Ashenvale)", 10, "Killing elite mobs in either camp (Battle for Ashenvale)", "Killing elite mobs in either camp will reward 10-15 reputation.")
          REP_AddGeneral(890, 4, 7, "Killing enemy Lieutenants (Battle for Ashenvale)", 400, "Killing enemy Lieutenants (Battle for Ashenvale)", "Killing enemy Lieutenants")
          REP_AddGeneral(890, 4, 7, "Killing enemy faction leader (Battle for Ashenvale)", 200, "Killing enemy faction leader (Battle for Ashenvale)", "Killing enemy faction leader")
          REP_AddGeneral(890, 4, 7, "Winning team friendly Lieutenants remaining (Battle for Ashenvale)", 200, "Winning team friendly Lieutenants remaining (Battle for Ashenvale)", "The winning team will receive 200 reputation per friendly Lieutenant remaining.")
        end
      end
			REP_AddGeneral(890, 4, 8, "Warsong Gulch flag capture", 35, "Warsong Gulch flag capture", "Every time your team captures a flag you gain 100 reputation")
		else
			REP_AddGeneral(890, 4, 8, "Warsong Gulch flag capture", 100, "Warsong Gulch flag capture", "Every time your team captures a flag you gain 100 reputation")
			REP_AddGeneral(890, 4, 8, "Warsong Gulch victory", 100, "Warsong Gulch victory", "Every time your team wins you gain 100 reputation")
			REP_AddGeneral(890, 4, 8, "Warsong Gulch loss", 35, "Warsong Gulch loss", "Every time your team lose you gain 35 reputation")
			if (ReputationGuide.AfterWoD) then
				----  TODO: Add Brawl reputation rewards
			end
		end

		---------------------------
		-- Stormpike Guard (Alterac Valley) 730
		---------------------------
		---- Quests
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(730, 4, 8, "Concerted Efforts", 150, {[20560] = 3, [20559] = 3, [20558] = 3}) -- Concerted Efforts QuestID: 8388
			REP_AddQuest(730, 4, 8, "Remember Alterac Valley!", 100, {[20560] = 3}) -- Remember Alterac Valley! QuestID: 8383
		end
		REP_AddQuest(730, 4, 8, "Crystal Cluster", 18.75, {[17423] = 5}) -- Crystal Cluster QuestID: 7386
		REP_AddQuest(730, 4, 8, 6881, 2.5, {[17423] = 1})
		REP_AddQuest(730, 4, 8, 6941, 10, {[17503] = 1})
		REP_AddQuest(730, 4, 8, 6942, 10, {[17502] = 1})
		REP_AddQuest(730, 4, 8, 6941, 10, {[17503] = 1})
		REP_AddQuest(730, 4, 8, 7027, 2.5)
		REP_AddQuest(730, 4, 8, 7026, 2.5, {[17643] = 1})
		REP_AddQuest(730, 4, 8, 6781, 2.5, {[17422] = 20})

		---------------------------
		-- The League of Arathor (Arathi Basin) 509
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterMoP) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(509, 4, 8, "Concerted Efforts", 100, {[20560] = 3, [20559] = 3, [20558] = 3}) -- Concerted Efforts QuestID: 8385
				REP_AddQuest(509, 4, 8, "Arathi Basin Resources!", 100, {[20559] = 3}) -- Arathi Basin Resources! QuestID: 8297 (and so many more...)
        if ReputationGuide.ShowClassicSODPhaseOne then
          REP_AddQuest(509, 4, 8, "Stranglethorn Lumber", 200, {["Shipment of Stranglethorn Lumber"] = 1}) -- Stranglethorn Lumber QuestID: 79990 (ItemId: 216491)
        end
      end
			REP_AddGeneral(509, 4, 8, "Arathi Basin collect 160 Resources", 10, "Collect 160 Resources", "For every 160 resources your team collects you gain 10 reputation")
			REP_AddGeneral(509, 4, 8, "Arathi Basin win (1500 Resources)", 100, "Arathi Basin win (1500 Resources)", "If your team wins with 1500 resources you will earn a total of 100 reputation")
		else
			REP_AddGeneral(509, 4, 8, "Arathi Basin collect 160 Resources", 50, "Collect 160 Resources", "For every 160 resources your team collects you gain 50 reputation")
			REP_AddGeneral(509, 4, 8, "Arathi Basin win (1500 Resources)", 500, "Arathi Basin win (1500 Resources)", "If your team wins with 1500 resources you will earn a total of 500 reputation")
		end

		---------------------------
		-- Wildhammer Clan 471
		---------------------------
		if (ReputationGuide.IsClassic) then
			---- Quests
			REP_AddQuest(471, 4, 8, 2880, 100, {[9259] = 5})
			REP_AddQuest(471, 4, 8, 2881, 25, {[9259] = 5})
			---- Mobs
			REP_AddMob(471, 4, 8, "Witherbark mobs", 5, zone.The_Hinterlands)
			REP_AddMob(471, 4, 8, "Vilebranch mobs", 5, zone.The_Hinterlands)
		end

		---------------------------
		-- Wintersaber Trainers 589
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(589, 4, 8, 4970, 50, {[12622] = 5, [12623] = 5})
				REP_AddQuest(589, 4, 8, 5201, 50)
				REP_AddQuest(589, 6, 8, 5981, 50)
			else
				REP_AddQuest(589, 4, 8, 4970, 250, {[12622] = 5, [12623] = 5})
				REP_AddQuest(589, 4, 8, 5201, 250)
				REP_AddQuest(589, 6, 8, 5981, 350)
			end
		else
			REP_AddQuest(589, 1, 4, 29032, 3000) -- Get Them While They're Young QuestID: 29032
      REP_AddQuest(589, 4, 6, 29035, 1500) -- A Cub's Cravings QuestID: 29035
			REP_AddQuest(589, 4, 6, 29037, 1500) -- 'Borrowing' From the Winterfall QuestID: 29037
			REP_AddQuest(589, 4, 6, 29038, 1500) -- Hunting Practice QuestID: 29038
			REP_AddQuest(589, 4, 6, 29040, 1500) -- Cub's First Toy QuestID: 29040
			REP_AddQuest(589, 5, 8, 29034, 42999) -- They Grow Up So Fast QuestID: 29034
		end

    if ReputationGuide.ShowClassicSODPhaseOne then
      ---------------------------
      -- Azeroth Commerce Authority 2586
      ---------------------------
      ---- Items
      REP_AddItems(2586, 4, 5, 300, {[211331] = 1}) -- 211331  Waylaid Supplies: Brilliant Smallfish
      REP_AddItems(2586, 4, 5, 300, {[210771] = 1}) -- 210771  Waylaid Supplies: Copper Bars
      REP_AddItems(2586, 4, 5, 300, {[211332] = 1}) -- 211332  Waylaid Supplies: Heavy Linen Bandages
      REP_AddItems(2586, 4, 5, 300, {[211329] = 1}) -- 211329  Waylaid Supplies: Herb Baked Eggs
      REP_AddItems(2586, 4, 5, 300, {[211315] = 1}) -- 211315  Waylaid Supplies: Light Leather
      REP_AddItems(2586, 4, 5, 300, {[211316] = 1}) -- 211316  Waylaid Supplies: Peacebloom
      REP_AddItems(2586, 4, 5, 300, {[211933] = 1}) -- 211933  Waylaid Supplies: Rough Stone
      REP_AddItems(2586, 4, 5, 300, {[211317] = 1}) -- 211317  Waylaid Supplies: Silverleaf
      REP_AddItems(2586, 4, 5, 300, {[211330] = 1}) -- 211330  Waylaid Supplies: Spiced Wolf Meat
      REP_AddItems(2586, 4, 5, 450, {[211328] = 1}) -- 211328  Waylaid Supplies: Brown Linen Robes
      REP_AddItems(2586, 4, 5, 450, {[211319] = 1}) -- 211319  Waylaid Supplies: Copper Shortswords
      REP_AddItems(2586, 4, 5, 450, {[211326] = 1}) -- 211326  Waylaid Supplies: Embossed Leather Vests
      REP_AddItems(2586, 4, 5, 450, {[211325] = 1}) -- 211325  Waylaid Supplies: Handstitched Leather Belts
      REP_AddItems(2586, 4, 5, 450, {[211934] = 1}) -- 211934  Waylaid Supplies: Healing Potions
      REP_AddItems(2586, 4, 5, 450, {[211321] = 1}) -- 211321  Waylaid Supplies: Lesser Magic Wands
      REP_AddItems(2586, 4, 5, 450, {[211318] = 1}) -- 211318  Waylaid Supplies: Minor Healing Potions
      REP_AddItems(2586, 4, 5, 450, {[211322] = 1}) -- 211322  Waylaid Supplies: Minor Wizard Oil
      REP_AddItems(2586, 4, 5, 450, {[211324] = 1}) -- 211324  Waylaid Supplies: Rough Boomsticks
      REP_AddItems(2586, 4, 5, 450, {[211323] = 1}) -- 211323  Waylaid Supplies: Rough Copper Bombs
      REP_AddItems(2586, 4, 5, 450, {[211320] = 1}) -- 211320  Waylaid Supplies: Runed Copper Pants
      REP_AddItems(2586, 5, 6, 500, {[211819] = 1}) -- 211819  Waylaid Supplies: Bronze Bars
      REP_AddItems(2586, 5, 6, 500, {[211822] = 1}) -- 211822  Waylaid Supplies: Bruiseweed
      REP_AddItems(2586, 5, 6, 500, {[211837] = 1}) -- 211837  Waylaid Supplies: Goblin Deviled Clams
      REP_AddItems(2586, 5, 6, 500, {[211838] = 1}) -- 211838  Waylaid Supplies: Heavy Wool Bandages
      REP_AddItems(2586, 5, 6, 500, {[211821] = 1}) -- 211821  Waylaid Supplies: Medium Leather
      REP_AddItems(2586, 5, 6, 500, {[211820] = 1}) -- 211820  Waylaid Supplies: Silver Bars
      REP_AddItems(2586, 5, 6, 500, {[211836] = 1}) -- 211836  Waylaid Supplies: Smoked Bear Meat
      REP_AddItems(2586, 5, 6, 500, {[211835] = 1}) -- 211835  Waylaid Supplies: Smoked Sagefish
      REP_AddItems(2586, 5, 6, 500, {[211823] = 1}) -- 211823  Waylaid Supplies: Swiftthistle
      REP_AddItems(2586, 5, 6, 650, {[211831] = 1}) -- 211831  Waylaid Supplies: Dark Leather Cloaks
      REP_AddItems(2586, 5, 6, 650, {[211833] = 1}) -- 211833  Waylaid Supplies: Gray Woolen Shirts
      REP_AddItems(2586, 5, 6, 650, {[211824] = 1}) -- 211824  Waylaid Supplies: Lesser Mana Potions
      REP_AddItems(2586, 5, 6, 650, {[211828] = 1}) -- 211828  Waylaid Supplies: Minor Mana Oil
      REP_AddItems(2586, 5, 6, 650, {[211825] = 1}) -- 211825  Waylaid Supplies: Rough Bronze Boots
      REP_AddItems(2586, 5, 6, 650, {[211829] = 1}) -- 211829  Waylaid Supplies: Small Bronze Bombs
      REP_AddItems(2586, 5, 6, 800, {[211935] = 1}) -- 211935  Waylaid Supplies: Elixir of Firepower
      REP_AddItems(2586, 5, 6, 800, {[211832] = 1}) -- 211832  Waylaid Supplies: Hillman's Shoulders
      REP_AddItems(2586, 5, 6, 800, {[211830] = 1}) -- 211830  Waylaid Supplies: Ornate Spyglasses
      REP_AddItems(2586, 5, 6, 800, {[211834] = 1}) -- 211834  Waylaid Supplies: Pearl-clasped Cloaks
      REP_AddItems(2586, 5, 6, 800, {[211827] = 1}) -- 211827  Waylaid Supplies: Runed Silver Rods
      REP_AddItems(2586, 5, 6, 800, {[211826] = 1}) -- 211826  Waylaid Supplies: Silver Skeleton Keys
    end
    ---- SOD phase 2
    if ReputationGuide.ShowClassicSODPhaseTwo then
      REP_AddItems(2586, 6, 7, 700, {[215413] = 1}) -- 215413  Waylaid Supplies: Formal White Shirts
      REP_AddItems(2586, 6, 7, 700, {[215421] = 1}) -- 215421  Waylaid Supplies: Fire Oil
      REP_AddItems(2586, 6, 7, 700, {[215391] = 1}) -- 215391  Waylaid Supplies: Wintersbite
      REP_AddItems(2586, 6, 7, 700, {[215420] = 1}) -- 215420  Waylaid Supplies: Rockscale Cod
      REP_AddItems(2586, 6, 7, 700, {[215389] = 1}) -- 215389  Waylaid Supplies: Fadeleaf
      REP_AddItems(2586, 6, 7, 700, {[215400] = 1}) -- 215400  Waylaid Supplies: Solid Grinding Stones
      REP_AddItems(2586, 6, 7, 700, {[215387] = 1}) -- 215387  Waylaid Supplies: Heavy Hide
      REP_AddItems(2586, 6, 7, 700, {[215392] = 1}) -- 215392  Waylaid Supplies: Purple Lotus
      REP_AddItems(2586, 6, 7, 700, {[215418] = 1}) -- 215418  Waylaid Supplies: Spider Sausages
      REP_AddItems(2586, 6, 7, 700, {[215417] = 1}) -- 215417  Waylaid Supplies: Soothing Turtle Bisque
      REP_AddItems(2586, 6, 7, 700, {[215419] = 1}) -- 215419  Waylaid Supplies: Heavy Silk Bandages
      REP_AddItems(2586, 6, 7, 700, {[215388] = 1}) -- 215388  Waylaid Supplies: Thick Leather
      REP_AddItems(2586, 6, 7, 700, {[215386] = 1}) -- 215386  Waylaid Supplies: Mithril Bars
      REP_AddItems(2586, 6, 7, 700, {[215390] = 1}) -- 215390  Waylaid Supplies: Khadgar's Whisker
      REP_AddItems(2586, 6, 7, 850, {[215411] = 1}) -- 215411  Waylaid Supplies: Frost Leather Cloaks
      REP_AddItems(2586, 6, 7, 850, {[215408] = 1}) -- 215408  Waylaid Supplies: Guardian Gloves
      REP_AddItems(2586, 6, 7, 850, {[215398] = 1}) -- 215398  Waylaid Supplies: Green Iron Bracers
      REP_AddItems(2586, 6, 7, 850, {[215403] = 1}) -- 215403  Waylaid Supplies: Deadly Scopes
      REP_AddItems(2586, 6, 7, 850, {[215402] = 1}) -- 215402  Waylaid Supplies: Big Iron Bombs
      REP_AddItems(2586, 6, 7, 850, {[215407] = 1}) -- 215407  Waylaid Supplies: Barbaric Shoulders
      REP_AddItems(2586, 6, 7, 850, {[215415] = 1}) -- 215415  Waylaid Supplies: Rich Purple Silk Shirts
      REP_AddItems(2586, 6, 7, 850, {[215399] = 1}) -- 215399  Waylaid Supplies: Heavy Mithril Gauntlets
      REP_AddItems(2586, 6, 7, 850, {[215414] = 1}) -- 215414  Waylaid Supplies: Crimson Silk Pantaloons
      REP_AddItems(2586, 6, 7, 850, {[215401] = 1}) -- 215401  Waylaid Supplies: Compact Harvest Reaper Kits
      REP_AddItems(2586, 6, 7, 850, {[215385] = 1}) -- 215385  Waylaid Supplies: Gold Bars
      REP_AddItems(2586, 6, 7, 850, {[215395] = 1}) -- 215395  Waylaid Supplies: Elixirs of Agility
      REP_AddItems(2586, 6, 7, 850, {[215393] = 1}) -- 215393  Waylaid Supplies: Greater Healing Potions
      REP_AddItems(2586, 6, 7, 1000, {[215416] = 1}) -- 215416  Waylaid Supplies: White Bandit Masks
      REP_AddItems(2586, 6, 7, 1000, {[215409] = 1}) -- 215409  Waylaid Supplies: Turtle Scale Bracers
      REP_AddItems(2586, 6, 7, 1000, {[215397] = 1}) -- 215397  Waylaid Supplies: Massive Iron Axes
      REP_AddItems(2586, 6, 7, 1000, {[215396] = 1}) -- 215396  Waylaid Supplies: Elixirs of Greater Defense
      REP_AddItems(2586, 6, 7, 1000, {[215404] = 1}) -- 215404  Waylaid Supplies: Mithril Blunderbuss
    end
    ---- SOD Phase 3
    if ReputationGuide.ShowClassicSODPhaseThree then
      REP_AddItems(2586, 7, 8, 950, {[220927] = 1}) -- 220927  Waylaid Supplies: Thick Hide
      REP_AddItems(2586, 7, 8, 950, {[220926] = 1}) -- 220926  Waylaid Supplies: Rugged Leather
      REP_AddItems(2586, 7, 8, 950, {[220925] = 1}) -- 220925  Waylaid Supplies: Thorium Bars
      REP_AddItems(2586, 7, 8, 950, {[220924] = 1}) -- 220924  Waylaid Supplies: Truesilver Bars
      REP_AddItems(2586, 7, 8, 950, {[220923] = 1}) -- 220923  Waylaid Supplies: Dreamfoil
      REP_AddItems(2586, 7, 8, 950, {[220922] = 1}) -- 220922  Waylaid Supplies: Sungrass
      REP_AddItems(2586, 7, 8, 950, {[220921] = 1}) -- 220921  Waylaid Supplies: Heavy Mageweave Bandages
      REP_AddItems(2586, 7, 8, 950, {[220920] = 1}) -- 220920  Waylaid Supplies: Tender Wolf Steaks
      REP_AddItems(2586, 7, 8, 950, {[220919] = 1}) -- 220919  Waylaid Supplies: Nightfin Soup
      REP_AddItems(2586, 7, 8, 950, {[220918] = 1}) -- 220918  Waylaid Supplies: Undermine Clam Chowder
      REP_AddItems(2586, 7, 8, 1300, {[220942] = 1}) -- 220942  Waylaid Supplies: Tuxedo Shirts
      REP_AddItems(2586, 7, 8, 1300, {[220940] = 1}) -- 220940  Waylaid Supplies: Black Mageweave Headbands
      REP_AddItems(2586, 7, 8, 1300, {[220938] = 1}) -- 220938  Waylaid Supplies: Wicked Leather Bracers
      REP_AddItems(2586, 7, 8, 1300, {[220937] = 1}) -- 220937  Waylaid Supplies: Rugged Armor Kits
      REP_AddItems(2586, 7, 8, 1300, {[220935] = 1}) -- 220935  Waylaid Supplies: Thorium Belts
      REP_AddItems(2586, 7, 8, 1300, {[220934] = 1}) -- 220934  Waylaid Supplies: Mithril Coifs
      REP_AddItems(2586, 7, 8, 1300, {[220932] = 1}) -- 220932  Waylaid Supplies: Thorium Grenades
      REP_AddItems(2586, 7, 8, 1300, {[220931] = 1}) -- 220931  Waylaid Supplies: Hi-Explosive Bombs
      REP_AddItems(2586, 7, 8, 1300, {[220930] = 1}) -- 220930  Waylaid Supplies: Major Healing Potions
      REP_AddItems(2586, 7, 8, 1300, {[220929] = 1}) -- 220929  Waylaid Supplies: Superior Mana Potions
      REP_AddItems(2586, 7, 8, 1300, {[220928] = 1}) -- 220928  Waylaid Supplies: Enchanted Thorium Bars
      REP_AddItems(2586, 7, 8, 1850, {[220941] = 1}) -- 220941  Waylaid Supplies: Runecloth Belts
      REP_AddItems(2586, 7, 8, 1850, {[220939] = 1}) -- 220939  Waylaid Supplies: Runic Leather Bracers
      REP_AddItems(2586, 7, 8, 1850, {[220936] = 1}) -- 220936  Waylaid Supplies: Truesilver Gauntlets
      REP_AddItems(2586, 7, 8, 1850, {[220933] = 1}) -- 220933  Waylaid Supplies: Thorium Rifles
    end
	else
		---------------------------
		-- Horde 67
		---------------------------
    ---- Quests
		if (ReputationGuide.IsClassic) then
      REP_AddGeneral(67, 5, 8, "Complete any Elder quest during the Lunar Festival", 50, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
		else
      REP_AddGeneral(67, 5, 8, "Complete any Elder quest during the Lunar Festival", 75, "Complete any Elder quest during the Lunar Festival", "Complete any Elder quest during the Lunar Festival")
		end
		
		---------------------------
		-- Orgrimmar 76
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if(ReputationGuide.IsClassic) then
				REP_AddQuest(76, 4, 8, 7832, 50, {[14047] = 20}) -- Additional Runecloth QuestID: 7832
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(76, 4, 8, 8815, 5, {[21438] = 1}) -- One Commendation Signet QuestID: 8815
				  REP_AddQuest(76, 4, 8, 8823, 75, {[21438] = 10}) -- Ten Commendation Signets QuestID: 8823
        end
			else
				REP_AddQuest(76, 4, 8, 7832, 75, {[14047] = 20}) -- Additional Runecloth QuestID: 7832
			end
		else
			REP_AddQuest(76, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(76, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(76, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
			REP_AddQuest(76, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
    ---- Spillover from Alterac Valley
	  REP_AddQuest(76, 4, 8, 7385, 18.75, {[17306] = 5}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 6801, 2.5, {[17306] = 1}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 6825, 10, {[17326] = 1}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 6826, 10, {[17327] = 1}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 6827, 10, {[17328] = 1}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 7027, 2.5, nil, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 7002, 2.5, {[17642] = 1}, nil, true, false, true)
	  REP_AddQuest(76, 4, 8, 6741, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
		  REP_AddItems(76, 4, 8, 250, {[45719] = 1})
		  REP_AddItems(76, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(76, 5, 8, "Killing (grey level) mobs in instances while wearing the Orgrimmar tabard.", 3, "Killing (grey level) mobs in instances while wearing the Orgrimmar tabard.", "Killing (grey level) mobs in instances while wearing the Orgrimmar tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(76, 5, 8, "Killing (grey level) bosses in instances while wearing the Orgrimmar tabard.", 60, "Killing (grey level) bosses in instances while wearing the Orgrimmar tabard.", "Killing (grey level) bosses in instances while wearing the Orgrimmar tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(76, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Orgrimmar tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Orgrimmar tabard.", "Killing (green or higher level) mobs in instances while wearing the Orgrimmar tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Thunder Bluff 81
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if(ReputationGuide.IsClassic) then
				REP_AddQuest(81, 4, 8, 7825, 50, {[14047] = 20}) -- Additional Runecloth QuestID: 7825
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(81, 4, 8, 8818, 5, {[21438] = 1}) -- One Commendation Signet QuestID: 8818
				  REP_AddQuest(81, 4, 8, 8825, 75, {[21438] = 10}) -- Ten Commendation Signets QuestID: 8825
        end
			else
				REP_AddQuest(81, 4, 8, 7825, 75, {[14047] = 20}) -- Additional Runecloth QuestID: 7825
			end
		else
			REP_AddQuest(81, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(81, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(81, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
			REP_AddQuest(81, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
    ---- Spillover from Alterac Valley
	  REP_AddQuest(81, 4, 8, 7385, 18.75, {[17306] = 5}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 6801, 2.5, {[17306] = 1}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 6825, 10, {[17326] = 1}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 6826, 10, {[17327] = 1}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 6827, 10, {[17328] = 1}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 7027, 2.5, nil, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 7002, 2.5, {[17642] = 1}, nil, true, false, true)
	  REP_AddQuest(81, 4, 8, 6741, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
		  REP_AddItems(81, 4, 8, 250, {[45722] = 1})
		  REP_AddItems(81, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(81, 5, 8, "Killing (grey level) mobs in instances while wearing the Thunder Bluff tabard.", 3, "Killing (grey level) mobs in instances while wearing the Thunder Bluff tabard.", "Killing (grey level) mobs in instances while wearing the Thunder Bluff tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(81, 5, 8, "Killing (grey level) bosses in instances while wearing the Thunder Bluff tabard.", 60, "Killing (grey level) bosses in instances while wearing the Thunder Bluff tabard.", "Killing (grey level) bosses in instances while wearing the Thunder Bluff tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(81, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Thunder Bluff tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Thunder Bluff tabard.", "Killing (green or higher level) mobs in instances while wearing the Thunder Bluff tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Undercity 68
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if(ReputationGuide.IsClassic) then
				REP_AddQuest(68, 4, 8, 7819, 50, {[14047] = 20}) -- Additional Runecloth QuestID: 7819
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(68, 4, 8, 8817, 5, {[21438] = 1}) -- One Commendation Signet QuestID: 8817
          REP_AddQuest(68, 4, 8, 8826, 75, {[21438] = 10}) -- Ten Commendation Signets QuestID: 8826
        end
			else
				REP_AddQuest(68, 4, 8, 7819, 75, {[14047] = 20}) -- Additional Runecloth QuestID: 7819
			end
		else
			REP_AddQuest(68, 4, 8, 1, 250, nil, ReputationGuide.LIMIT_TYPE_Cook)
		  REP_AddQuest(68, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
		  REP_AddQuest(68, 4, 8, 3, 250, nil, ReputationGuide.LIMIT_TYPE_Fish)
		  REP_AddQuest(68, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
    ---- Spillover from Alterac Valley
		REP_AddQuest(68, 4, 8, 7385, 18.75, {[17306] = 5}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 6801, 2.5, {[17306] = 1}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 6825, 10, {[17326] = 1}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 6826, 10, {[17327] = 1}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 6827, 10, {[17328] = 1}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 7027, 2.5, nil, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 7002, 2.5, {[17642] = 1}, nil, true, false, true)
		REP_AddQuest(68, 4, 8, 6741, 2.5, {[17422] = 20}, nil, true, false, true)
		if (ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(68, 4, 8, 250, {[45723] = 1})
			REP_AddItems(68, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(68, 5, 8, "Killing (grey level) mobs in instances while wearing the Undercity tabard.", 3, "Killing mobs in instances while wearing the Undercity tabard.", "Killing mobs in instances while wearing the Undercity tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(68, 5, 8, "Killing (grey level) bosses in instances while wearing the Undercity tabard.", 60, "Killing bosses in instances while wearing the Undercity tabard.", "Killing bosses in instances while wearing the Undercity tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(68, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Undercity tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Undercity tabard.", "Killing (green or higher level) mobs in instances while wearing the Undercity tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Darkspear Trolls 530
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterWotlk) then
			if(ReputationGuide.IsClassic) then
				REP_AddQuest(530, 4, 8, 7837, 50, {[14047] = 20}) -- Additional Runecloth QuestID: 7837
        if ReputationGuide.IsClassicPhaseFive then
          REP_AddQuest(530, 4, 8, 8816, 5, {[21438] = 1}) -- One Commendation Signet QuestID: 8816
				  REP_AddQuest(530, 4, 8, 8824, 75, {[21438] = 10}) -- Ten Commendation Signets QuestID: 8824
        end
			else
				REP_AddQuest(530, 4, 8, 7837, 75, {[14047] = 20}) -- Additional Runecloth QuestID: 7837
			end
		else
			REP_AddQuest(530, 4, 8, 2, 65, nil, ReputationGuide.LIMIT_TYPE_Cook)
			REP_AddQuest(530, 4, 8, 4, 65, nil, ReputationGuide.LIMIT_TYPE_Fish)
		end
		---- Spillover from Alterac Valley
		REP_AddQuest(530, 4, 8, 7385, 18.75, {[17306] = 5}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 6801, 2.5, {[17306] = 1}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 6825, 10, {[17326] = 1}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 6826, 10, {[17327] = 1}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 6827, 10, {[17328] = 1}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 7027, 2.5, nil, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 7002, 2.5, {[17642] = 1}, nil, true, false, true)
		REP_AddQuest(530, 4, 8, 6741, 2.5, {[17422] = 20}, nil, true, false, true)
		if(ReputationGuide.AfterTBC) then
			---- Items
			REP_AddItems(530, 4, 8, 250, {[45720] = 1})
			REP_AddItems(530, 4, 8, 62.5, {[4] = 1})
      if (ReputationGuide.AfterWotlk) then
        ---- General
        REP_AddGeneral(530, 5, 8, "Killing (grey level) mobs in instances while wearing the Darkspear tabard.", 3, "Killing (grey level) mobs in instances while wearing the Darkspear tabard.", "Killing (grey level) mobs in instances while wearing the Darkspear tabard will reward you roughly 3 reputation per kill.")
        REP_AddGeneral(530, 5, 8, "Killing (grey level) bosses in instances while wearing the Darkspear tabard.", 60, "Killing (grey level) bosses in instances while wearing the Darkspear tabard.", "Killing (grey level) bosses in instances while wearing the Darkspear tabard will reward you roughly 60 reputation per kill.")
        REP_AddGeneral(530, 5, 8, "Killing (green or higher level) mobs in instances while wearing the Darkspear tabard.", 15, "Killing (green or higher level) mobs in instances while wearing the Darkspear tabard.", "Killing (green or higher level) mobs in instances while wearing the Darkspear tabard will reward you roughly 15 reputation per kill.")
      end
    end

		---------------------------
		-- Horde Forces
		---------------------------
		---------------------------
		-- Warsong Outriders (Warsong Gulch) 889
		---------------------------
		---- Quests
		if (not ReputationGuide.AfterMoP) then
			if (ReputationGuide.IsClassic) then
				REP_AddQuest(889, 4, 8, "For Great Honor", 100, {[20560] = 3, [20559] = 3, [20558] = 3}) -- For Great Honor QuestID: 8388
				REP_AddQuest(889, 4, 8, "Battle of Warsong Gulch", 50, {[20558] = 3}) -- Battle of Warsong Gulch QuestID: 8435 (and so many more...)
        if ReputationGuide.ShowClassicSODPhaseOne then
          REP_AddQuest(889, 4, 8, "Clear the Forest!", 1000, {["Silverwing Sentinel Charm"] = 1}) -- Clear the Forest! QuestID: 79098 (ItemID: 211813)
          REP_AddGeneral(889, 4, 7, "Killing elite mobs in either camp (Battle for Ashenvale)", 10, "Killing elite mobs in either camp (Battle for Ashenvale)", "Killing elite mobs in either camp will reward 10-15 reputation.")
          REP_AddGeneral(889, 4, 7, "Killing enemy Lieutenants (Battle for Ashenvale)", 400, "Killing enemy Lieutenants (Battle for Ashenvale)", "Killing enemy Lieutenants")
          REP_AddGeneral(889, 4, 7, "Killing enemy faction leader (Battle for Ashenvale)", 200, "Killing enemy faction leader (Battle for Ashenvale)", "Killing enemy faction leader")
          REP_AddGeneral(889, 4, 7, "Winning team friendly Lieutenants remaining (Battle for Ashenvale)", 200, "Winning team friendly Lieutenants remaining  (Battle for Ashenvale)", "The winning team will receive 200 reputation per friendly Lieutenant remaining.")
        end
      end
			REP_AddGeneral(889, 4, 8, "Warsong Gulch flag capture", 35, "Warsong Gulch flag capture", "Every time your team captures a flag you gain 35 reputation")
		else
			REP_AddGeneral(889, 4, 8, "Warsong Gulch flag capture", 100, "Warsong Gulch flag capture", "Every time your team captures a flag you gain 100 reputation")
			REP_AddGeneral(889, 4, 8, "Warsong Gulch victory", 100, "Warsong Gulch victory", "Every time your team wins you gain 100 reputation")
			REP_AddGeneral(889, 4, 8, "Warsong Gulch loss", 35, "Warsong Gulch loss", "Every time your team lose you gain 35 reputation")
			if (ReputationGuide.AfterWoD) then
				----  TODO: Add Brawl reputation rewards from
			end
		end

		---------------------------
		-- Frostwolf Clan (Alterac Valley) 729
		---------------------------
		---- Quests
		if (ReputationGuide.IsClassic) then
			REP_AddQuest(729, 4, 8, "For Great Honor", 150, {[20560] = 3, [20559] = 3, [20558] = 3}) -- For Great Honor QuestID: 8388
			REP_AddQuest(729, 4, 8, "Invaders of Alterac Valley", 100, {[20560] = 3}) -- Invaders of Alterac Valley QuestID: 8387
		end
	  REP_AddQuest(729, 4, 8, 7385, 18.75, {[17306] = 5})
	  REP_AddQuest(729, 4, 8, 6801, 2.5, {[17306] = 1})
	  REP_AddQuest(729, 4, 8, 6825, 10, {[17326] = 1})
	  REP_AddQuest(729, 4, 8, 6826, 10, {[17327] = 1})
	  REP_AddQuest(729, 4, 8, 6827, 10, {[17328] = 1})
	  REP_AddQuest(729, 4, 8, 7027, 2.5)
	  REP_AddQuest(729, 4, 8, 7002, 2.5, {[17642] = 1})
	  REP_AddQuest(729, 4, 8, 6741, 2.5, {[17422] = 20})

		---------------------------
		-- The Defilers (Arathi Basin) 510
		---------------------------
		---- General
		if (not ReputationGuide.AfterMoP) then
			if (ReputationGuide.IsClassic) then
				---- Quests
				REP_AddQuest(510, 4, 8, "For Great Honor", 100, {[20560] = 3, [20559] = 3, [20558] = 3}) -- For Great Honor QuestID: 8388
				REP_AddQuest(510, 4, 8, "Arathi Basin Resources!", 75, {[20559] = 1}) -- Arathi Basin Resources! QuestID: 8297 (and so many more...)
        if ReputationGuide.ShowClassicSODPhaseOne then
          REP_AddQuest(510, 4, 8, "Stranglethorn Lumber", 200, {["Shipment of Stranglethorn Lumber"] = 1}) -- Stranglethorn Lumber QuestID: 79991 (ItemId: 216491)
        end
      end
			---- General
			REP_AddGeneral(510, 4, 8, "Arathi Basin collect 160 Resources", 10, "Collect 160 Resources", "For every 160 resources your team collects you gain 10 reputation")
		  REP_AddGeneral(510, 4, 8, "Arathi Basin win (1500 Resources)", 100, "Arathi Basin win (1500 Resources)", "If your team wins with 1500 resources you will earn a total of 100 reputation")
		else
			---- General
			REP_AddGeneral(510, 4, 8, "Arathi Basin collect 160 Resources", 50, "Collect 160 Resources", "For every 160 resources your team collects you gain 50 reputation")
		  REP_AddGeneral(510, 4, 8, "Arathi Basin win (1500 Resources)", 500, "Arathi Basin win (1500 Resources)", "If your team wins with 1500 resources you will earn a total of 500 reputation")
		end


    if ReputationGuide.ShowClassicSODPhaseOne then
      ---------------------------
      -- Durotar Supply and Logistics 2587
      ---------------------------
      ---- Items
      REP_AddItems(2587, 4, 5, 300, {[211331] = 1}) -- 211331  Waylaid Supplies: Brilliant Smallfish
      REP_AddItems(2587, 4, 5, 300, {[210771] = 1}) -- 210771  Waylaid Supplies: Copper Bars
      REP_AddItems(2587, 4, 5, 300, {[211332] = 1}) -- 211332  Waylaid Supplies: Heavy Linen Bandages
      REP_AddItems(2587, 4, 5, 300, {[211329] = 1}) -- 211329  Waylaid Supplies: Herb Baked Eggs
      REP_AddItems(2587, 4, 5, 300, {[211315] = 1}) -- 211315  Waylaid Supplies: Light Leather
      REP_AddItems(2587, 4, 5, 300, {[211316] = 1}) -- 211316  Waylaid Supplies: Peacebloom
      REP_AddItems(2587, 4, 5, 300, {[211933] = 1}) -- 211933  Waylaid Supplies: Rough Stone
      REP_AddItems(2587, 4, 5, 300, {[211317] = 1}) -- 211317  Waylaid Supplies: Silverleaf
      REP_AddItems(2587, 4, 5, 300, {[211330] = 1}) -- 211330  Waylaid Supplies: Spiced Wolf Meat
      REP_AddItems(2587, 4, 5, 450, {[211328] = 1}) -- 211328  Waylaid Supplies: Brown Linen Robes
      REP_AddItems(2587, 4, 5, 450, {[211319] = 1}) -- 211319  Waylaid Supplies: Copper Shortswords
      REP_AddItems(2587, 4, 5, 450, {[211326] = 1}) -- 211326  Waylaid Supplies: Embossed Leather Vests
      REP_AddItems(2587, 4, 5, 450, {[211325] = 1}) -- 211325  Waylaid Supplies: Handstitched Leather Belts
      REP_AddItems(2587, 4, 5, 450, {[211934] = 1}) -- 211934  Waylaid Supplies: Healing Potions
      REP_AddItems(2587, 4, 5, 450, {[211321] = 1}) -- 211321  Waylaid Supplies: Lesser Magic Wands
      REP_AddItems(2587, 4, 5, 450, {[211318] = 1}) -- 211318  Waylaid Supplies: Minor Healing Potions
      REP_AddItems(2587, 4, 5, 450, {[211322] = 1}) -- 211322  Waylaid Supplies: Minor Wizard Oil
      REP_AddItems(2587, 4, 5, 450, {[211324] = 1}) -- 211324  Waylaid Supplies: Rough Boomsticks
      REP_AddItems(2587, 4, 5, 450, {[211323] = 1}) -- 211323  Waylaid Supplies: Rough Copper Bombs
      REP_AddItems(2587, 4, 5, 450, {[211320] = 1}) -- 211320  Waylaid Supplies: Runed Copper Pants
      REP_AddItems(2587, 5, 6, 500, {[211819] = 1}) -- 211819  Waylaid Supplies: Bronze Bars
      REP_AddItems(2587, 5, 6, 500, {[211822] = 1}) -- 211822  Waylaid Supplies: Bruiseweed
      REP_AddItems(2587, 5, 6, 500, {[211837] = 1}) -- 211837  Waylaid Supplies: Goblin Deviled Clams
      REP_AddItems(2587, 5, 6, 500, {[211838] = 1}) -- 211838  Waylaid Supplies: Heavy Wool Bandages
      REP_AddItems(2587, 5, 6, 500, {[211821] = 1}) -- 211821  Waylaid Supplies: Medium Leather
      REP_AddItems(2587, 5, 6, 500, {[211820] = 1}) -- 211820  Waylaid Supplies: Silver Bars
      REP_AddItems(2587, 5, 6, 500, {[211836] = 1}) -- 211836  Waylaid Supplies: Smoked Bear Meat
      REP_AddItems(2587, 5, 6, 500, {[211835] = 1}) -- 211835  Waylaid Supplies: Smoked Sagefish
      REP_AddItems(2587, 5, 6, 500, {[211823] = 1}) -- 211823  Waylaid Supplies: Swiftthistle
      REP_AddItems(2587, 5, 6, 650, {[211831] = 1}) -- 211831  Waylaid Supplies: Dark Leather Cloaks
      REP_AddItems(2587, 5, 6, 650, {[211833] = 1}) -- 211833  Waylaid Supplies: Gray Woolen Shirts
      REP_AddItems(2587, 5, 6, 650, {[211824] = 1}) -- 211824  Waylaid Supplies: Lesser Mana Potions
      REP_AddItems(2587, 5, 6, 650, {[211828] = 1}) -- 211828  Waylaid Supplies: Minor Mana Oil
      REP_AddItems(2587, 5, 6, 650, {[211825] = 1}) -- 211825  Waylaid Supplies: Rough Bronze Boots
      REP_AddItems(2587, 5, 6, 650, {[211829] = 1}) -- 211829  Waylaid Supplies: Small Bronze Bombs
      REP_AddItems(2587, 5, 6, 800, {[211935] = 1}) -- 211935  Waylaid Supplies: Elixir of Firepower
      REP_AddItems(2587, 5, 6, 800, {[211832] = 1}) -- 211832  Waylaid Supplies: Hillman's Shoulders
      REP_AddItems(2587, 5, 6, 800, {[211830] = 1}) -- 211830  Waylaid Supplies: Ornate Spyglasses
      REP_AddItems(2587, 5, 6, 800, {[211834] = 1}) -- 211834  Waylaid Supplies: Pearl-clasped Cloaks
      REP_AddItems(2587, 5, 6, 800, {[211827] = 1}) -- 211827  Waylaid Supplies: Runed Silver Rods
      REP_AddItems(2587, 5, 6, 800, {[211826] = 1}) -- 211826  Waylaid Supplies: Silver Skeleton Keys
    end
    ---- SOD phase 2
    if ReputationGuide.ShowClassicSODPhaseTwo then
      REP_AddItems(2587, 6, 7, 700, {[215413] = 1}) -- 215413  Waylaid Supplies: Formal White Shirts
      REP_AddItems(2587, 6, 7, 700, {[215421] = 1}) -- 215421  Waylaid Supplies: Fire Oil
      REP_AddItems(2587, 6, 7, 700, {[215391] = 1}) -- 215391  Waylaid Supplies: Wintersbite
      REP_AddItems(2587, 6, 7, 700, {[215420] = 1}) -- 215420  Waylaid Supplies: Rockscale Cod
      REP_AddItems(2587, 6, 7, 700, {[215389] = 1}) -- 215389  Waylaid Supplies: Fadeleaf
      REP_AddItems(2587, 6, 7, 700, {[215400] = 1}) -- 215400  Waylaid Supplies: Solid Grinding Stones
      REP_AddItems(2587, 6, 7, 700, {[215387] = 1}) -- 215387  Waylaid Supplies: Heavy Hide
      REP_AddItems(2587, 6, 7, 700, {[215392] = 1}) -- 215392  Waylaid Supplies: Purple Lotus
      REP_AddItems(2587, 6, 7, 700, {[215418] = 1}) -- 215418  Waylaid Supplies: Spider Sausages
      REP_AddItems(2587, 6, 7, 700, {[215417] = 1}) -- 215417  Waylaid Supplies: Soothing Turtle Bisque
      REP_AddItems(2587, 6, 7, 700, {[215419] = 1}) -- 215419  Waylaid Supplies: Heavy Silk Bandages
      REP_AddItems(2587, 6, 7, 700, {[215388] = 1}) -- 215388  Waylaid Supplies: Thick Leather
      REP_AddItems(2587, 6, 7, 700, {[215386] = 1}) -- 215386  Waylaid Supplies: Mithril Bars
      REP_AddItems(2587, 6, 7, 700, {[215390] = 1}) -- 215390  Waylaid Supplies: Khadgar's Whisker
      REP_AddItems(2587, 6, 7, 850, {[215411] = 1}) -- 215411  Waylaid Supplies: Frost Leather Cloaks
      REP_AddItems(2587, 6, 7, 850, {[215408] = 1}) -- 215408  Waylaid Supplies: Guardian Gloves
      REP_AddItems(2587, 6, 7, 850, {[215398] = 1}) -- 215398  Waylaid Supplies: Green Iron Bracers
      REP_AddItems(2587, 6, 7, 850, {[215403] = 1}) -- 215403  Waylaid Supplies: Deadly Scopes
      REP_AddItems(2587, 6, 7, 850, {[215402] = 1}) -- 215402  Waylaid Supplies: Big Iron Bombs
      REP_AddItems(2587, 6, 7, 850, {[215407] = 1}) -- 215407  Waylaid Supplies: Barbaric Shoulders
      REP_AddItems(2587, 6, 7, 850, {[215415] = 1}) -- 215415  Waylaid Supplies: Rich Purple Silk Shirts
      REP_AddItems(2587, 6, 7, 850, {[215399] = 1}) -- 215399  Waylaid Supplies: Heavy Mithril Gauntlets
      REP_AddItems(2587, 6, 7, 850, {[215414] = 1}) -- 215414  Waylaid Supplies: Crimson Silk Pantaloons
      REP_AddItems(2587, 6, 7, 850, {[215401] = 1}) -- 215401  Waylaid Supplies: Compact Harvest Reaper Kits
      REP_AddItems(2587, 6, 7, 850, {[215385] = 1}) -- 215385  Waylaid Supplies: Gold Bars
      REP_AddItems(2587, 6, 7, 850, {[215395] = 1}) -- 215395  Waylaid Supplies: Elixirs of Agility
      REP_AddItems(2587, 6, 7, 850, {[215393] = 1}) -- 215393  Waylaid Supplies: Greater Healing Potions
      REP_AddItems(2587, 6, 7, 1000, {[215416] = 1}) -- 215416  Waylaid Supplies: White Bandit Masks
      REP_AddItems(2587, 6, 7, 1000, {[215409] = 1}) -- 215409  Waylaid Supplies: Turtle Scale Bracers
      REP_AddItems(2587, 6, 7, 1000, {[215397] = 1}) -- 215397  Waylaid Supplies: Massive Iron Axes
      REP_AddItems(2587, 6, 7, 1000, {[215396] = 1}) -- 215396  Waylaid Supplies: Elixirs of Greater Defense
      REP_AddItems(2587, 6, 7, 1000, {[215404] = 1}) -- 215404  Waylaid Supplies: Mithril Blunderbuss
    end
    ---- SOD Phase 3
    if ReputationGuide.ShowClassicSODPhaseThree then
      REP_AddItems(2587, 7, 8, 950, {[220927] = 1}) -- 220927  Waylaid Supplies: Thick Hide
      REP_AddItems(2587, 7, 8, 950, {[220926] = 1}) -- 220926  Waylaid Supplies: Rugged Leather
      REP_AddItems(2587, 7, 8, 950, {[220925] = 1}) -- 220925  Waylaid Supplies: Thorium Bars
      REP_AddItems(2587, 7, 8, 950, {[220924] = 1}) -- 220924  Waylaid Supplies: Truesilver Bars
      REP_AddItems(2587, 7, 8, 950, {[220923] = 1}) -- 220923  Waylaid Supplies: Dreamfoil
      REP_AddItems(2587, 7, 8, 950, {[220922] = 1}) -- 220922  Waylaid Supplies: Sungrass
      REP_AddItems(2587, 7, 8, 950, {[220921] = 1}) -- 220921  Waylaid Supplies: Heavy Mageweave Bandages
      REP_AddItems(2587, 7, 8, 950, {[220920] = 1}) -- 220920  Waylaid Supplies: Tender Wolf Steaks
      REP_AddItems(2587, 7, 8, 950, {[220919] = 1}) -- 220919  Waylaid Supplies: Nightfin Soup
      REP_AddItems(2587, 7, 8, 950, {[220918] = 1}) -- 220918  Waylaid Supplies: Undermine Clam Chowder
      REP_AddItems(2587, 7, 8, 1300, {[220942] = 1}) -- 220942  Waylaid Supplies: Tuxedo Shirts
      REP_AddItems(2587, 7, 8, 1300, {[220940] = 1}) -- 220940  Waylaid Supplies: Black Mageweave Headbands
      REP_AddItems(2587, 7, 8, 1300, {[220938] = 1}) -- 220938  Waylaid Supplies: Wicked Leather Bracers
      REP_AddItems(2587, 7, 8, 1300, {[220937] = 1}) -- 220937  Waylaid Supplies: Rugged Armor Kits
      REP_AddItems(2587, 7, 8, 1300, {[220935] = 1}) -- 220935  Waylaid Supplies: Thorium Belts
      REP_AddItems(2587, 7, 8, 1300, {[220934] = 1}) -- 220934  Waylaid Supplies: Mithril Coifs
      REP_AddItems(2587, 7, 8, 1300, {[220932] = 1}) -- 220932  Waylaid Supplies: Thorium Grenades
      REP_AddItems(2587, 7, 8, 1300, {[220931] = 1}) -- 220931  Waylaid Supplies: Hi-Explosive Bombs
      REP_AddItems(2587, 7, 8, 1300, {[220930] = 1}) -- 220930  Waylaid Supplies: Major Healing Potions
      REP_AddItems(2587, 7, 8, 1300, {[220929] = 1}) -- 220929  Waylaid Supplies: Superior Mana Potions
      REP_AddItems(2587, 7, 8, 1300, {[220928] = 1}) -- 220928  Waylaid Supplies: Enchanted Thorium Bars
      REP_AddItems(2587, 7, 8, 1850, {[220941] = 1}) -- 220941  Waylaid Supplies: Runecloth Belts
      REP_AddItems(2587, 7, 8, 1850, {[220939] = 1}) -- 220939  Waylaid Supplies: Runic Leather Bracers
      REP_AddItems(2587, 7, 8, 1850, {[220936] = 1}) -- 220936  Waylaid Supplies: Truesilver Gauntlets
      REP_AddItems(2587, 7, 8, 1850, {[220933] = 1}) -- 220933  Waylaid Supplies: Thorium Rifles
    end
	end

--------------------------------------------------
-- Factions released 'during' Seasonal classic
--------------------------------------------------
if ReputationGuide.ShowClassicSODPhaseThree then
  ---------------------------
	-- Emerald Wardens 2641 --
	---------------------------
  ---- Quests
  -- DuskWood
  REP_AddQuest(2641, 4, 8, 81716, 10) -- QuestID: 81716 - Recover Incursion Field Report: Duskwood
  REP_AddQuest(2641, 4, 8, 81730, 75) -- QuestID: 81730 - Duskwood Mission I: Defeat Worgen
  REP_AddQuest(2641, 4, 8, 81731, 75) -- QuestID: 81731 - Duskwood Mission II: Defeat Ogres
  REP_AddQuest(2641, 4, 8, 81732, 75) -- QuestID: 81732 - Duskwood Mission III: Defeat Dragonkin
  REP_AddQuest(2641, 4, 8, 81733, 75) -- QuestID: 81733 - Duskwood Mission IV: Ogre Intelligence
  REP_AddQuest(2641, 4, 8, 81734, 75) -- QuestID: 81734 - Duskwood Mission V: Worgen Intelligence
  REP_AddQuest(2641, 4, 8, 81735, 75) -- QuestID: 81735 - Duskwood Mission VI: Dragon Intelligence
  REP_AddQuest(2641, 4, 8, 81736, 75) -- QuestID: 81736 - Duskwood Mission VII: Recover Shadowscythe
  REP_AddQuest(2641, 4, 8, 81737, 75) -- QuestID: 81737 - Duskwood Mission VIII: Recover Ogre Magi text
  REP_AddQuest(2641, 4, 8, 81738, 75) -- QuestID: 81738 - Duskwood Mission IX: Recover Dragon Egg
  REP_AddQuest(2641, 4, 8, 81739, 75) -- QuestID: 81739 - Duskwood Mission X: Nightmare Moss
  REP_AddQuest(2641, 4, 8, 81740, 75) -- QuestID: 81740 - Duskwood Mission XI: Cold Iron Ore
  REP_AddQuest(2641, 4, 8, 81741, 75) -- QuestID: 81741 - Duskwood Mission XII: Dream-Touched Dragonscale
  REP_AddQuest(2641, 4, 8, 81742, 200) -- QuestID: 81742 - Duskwood Mission XIII: Defeat Ylanthrius
  REP_AddQuest(2641, 4, 8, 81743, 75) -- QuestID: 81743 - Duskwood Mission XIV: Defeat Vvarc'zul
  REP_AddQuest(2641, 4, 8, 81744, 75) -- QuestID: 81744 - Duskwood Mission XV: Defeat Amokarok
  REP_AddQuest(2641, 4, 8, 81745, 75) -- QuestID: 81745 - Duskwood Mission XVI: Rescue Kroll Mountainshade
  REP_AddQuest(2641, 4, 8, 81746, 75) -- QuestID: 81746 - Duskwood Mission XVII: Rescue Alara Grovemender
  REP_AddQuest(2641, 4, 8, 81747, 75) -- QuestID: 81747 - Duskwood Mission XVIII: Rescue Elenora Marshwalker
  -- Ashenvale
  REP_AddQuest(2641, 4, 8, 81727, 10) -- QuestID: 81727 - Recover Incursion Field Report: Ashenvale
  REP_AddQuest(2641, 4, 8, 81768, 75) -- QuestID: 81768 - Ashenvale Mission I: Defeat Satyrs
  REP_AddQuest(2641, 4, 8, 81769, 75) -- QuestID: 81769 - Ashenvale Mission II: Defeat Treants
  REP_AddQuest(2641, 4, 8, 81770, 75) -- QuestID: 81770 - Ashenvale Mission III: Defeat Dragonkin
  REP_AddQuest(2641, 4, 8, 81771, 75) -- QuestID: 81771 - Ashenvale Mission IV: Dragon Intelligence
  REP_AddQuest(2641, 4, 8, 81772, 75) -- QuestID: 81772 - Ashenvale Mission V: Satyr Intelligence
  REP_AddQuest(2641, 4, 8, 81773, 75) -- QuestID: 81773 - Ashenvale Mission VI: Treant Intelligence
  REP_AddQuest(2641, 4, 8, 81774, 75) -- QuestID: 81774 - Ashenvale Mission VII: Recover Dreamengine
  REP_AddQuest(2641, 4, 8, 81775, 75) -- QuestID: 81775 - Ashenvale Mission VIII: Recover Azsharan Prophecy
  REP_AddQuest(2641, 4, 8, 81776, 75) -- QuestID: 81776 - Ashenvale Mission IX: Recover Dream-Touched Dragonegg
  REP_AddQuest(2641, 4, 8, 81777, 75) -- QuestID: 81777 - Ashenvale Mission X: Dreamroot
  REP_AddQuest(2641, 4, 8, 81778, 75) -- QuestID: 81778 - Ashenvale Mission XI: Fool's Gold Dust
  REP_AddQuest(2641, 4, 8, 81779, 75) -- QuestID: 81779 - Ashenvale Mission XII: Dream-Infused Dragonscale
  REP_AddQuest(2641, 4, 8, 81780, 200) -- QuestID: 81780 - Ashenvale Mission XIII: Defeat Larsera
  REP_AddQuest(2641, 4, 8, 81781, 75) -- QuestID: 81781 - Ashenvale Mission XIV: Defeat Zalius
  REP_AddQuest(2641, 4, 8, 81782, 75) -- QuestID: 81782 - Ashenvale Mission XV: Defeat Shredder 9000
  REP_AddQuest(2641, 4, 8, 81783, 75) -- QuestID: 81783 - Ashenvale Mission XVI: Rescue Alyssian Windcaller
  REP_AddQuest(2641, 4, 8, 81784, 75) -- QuestID: 81784 - Ashenvale Mission XVII: Rescue Doran Dreambough
  REP_AddQuest(2641, 4, 8, 81785, 75) -- QuestID: 81785 - Ashenvale Mission XVIII: Rescue Maseara Autumnmoon
  -- Hinterlands
  REP_AddQuest(2641, 4, 8, 81786, 75) -- QuestID: 81786 - Hinterlands Mission I: Defeat Moonkin
  REP_AddQuest(2641, 4, 8, 81787, 75) -- QuestID: 81787 - Hinterlands Mission II: Defeat Giant Turtles
  REP_AddQuest(2641, 4, 8, 81788, 75) -- QuestID: 81788 - Hinterlands Mission III: Defeat Dragonkin
  REP_AddQuest(2641, 4, 8, 81789, 75) -- QuestID: 81789 - Hinterlands Mission IV: Dragon Intelligence
  REP_AddQuest(2641, 4, 8, 81817, 75) -- QuestID: 81817 - Hinterlands Mission V: Turtle Intelligence
  REP_AddQuest(2641, 4, 8, 81820, 75) -- QuestID: 81820 - Hinterlands Mission VI: Moonkin Intelligence
  REP_AddQuest(2641, 4, 8, 81826, 75) -- QuestID: 81826 - Hinterlands Mission VII: Recover Star-Touched Dragonegg
  REP_AddQuest(2641, 4, 8, 81830, 75) -- QuestID: 81830 - Hinterlands Mission VIII: Recover Elunar Relic
  REP_AddQuest(2641, 4, 8, 81832, 75) -- QuestID: 81832 - Hinterlands Mission IX: Recover Dreampearl
  REP_AddQuest(2641, 4, 8, 81833, 75) -- QuestID: 81833 - Hinterlands Mission X: Star Lotus
  REP_AddQuest(2641, 4, 8, 81834, 75) -- QuestID: 81834 - Hinterlands Mission XI: Starsilver Ore
  REP_AddQuest(2641, 4, 8, 81835, 75) -- QuestID: 81835 - Hinterlands Mission XII: Starshells
  REP_AddQuest(2641, 4, 8, 81837, 200) -- QuestID: 81837 - Hinterlands Mission XIII: Defeat Florius
  REP_AddQuest(2641, 4, 8, 81838, 75) -- QuestID: 81838 - Hinterlands Mission XIV: Defeat Doomkin
  REP_AddQuest(2641, 4, 8, 81839, 75) -- QuestID: 81839 - Hinterlands Mission XV: Defeat Ghamoo-Raja
  REP_AddQuest(2641, 4, 8, 81850, 75) -- QuestID: 81850 - Hinterlands Mission XVI: Rescue Elianar Shadowdrinker
  REP_AddQuest(2641, 4, 8, 81851, 75) -- QuestID: 81851 - Hinterlands Mission XVII: Rescue Serlina Starbright
  REP_AddQuest(2641, 4, 8, 81852, 75) -- QuestID: 81852 - Hinterlands Mission XVIII: Rescue Veanna Cloudsleeper
  -- Feralas
  REP_AddQuest(2641, 4, 8, 81855, 75) -- QuestID: 81855 - Feralas Mission I: Defeat Children of Cenarius
  REP_AddQuest(2641, 4, 8, 81856, 75) -- QuestID: 81856 - Feralas Mission II: Defeat Harpies
  REP_AddQuest(2641, 4, 8, 81857, 75) -- QuestID: 81857 - Feralas Mission III: Defeat Dragonkin
  REP_AddQuest(2641, 4, 8, 81858, 75) -- QuestID: 81858 - Feralas Mission IV: Dragon Intelligence
  REP_AddQuest(2641, 4, 8, 81859, 75) -- QuestID: 81859 - Feralas Mission V: Cenarion Intelligence
  REP_AddQuest(2641, 4, 8, 81860, 75) -- QuestID: 81860 - Feralas Mission VI: Harpy Intelligence
  REP_AddQuest(2641, 4, 8, 81861, 75) -- QuestID: 81861 - Feralas Mission VII: Recover Moonglow Dragonegg
  REP_AddQuest(2641, 4, 8, 81863, 75) -- QuestID: 81863 - Feralas Mission VIII: Recover Keeper's Notes
  REP_AddQuest(2641, 4, 8, 81864, 75) -- QuestID: 81864 - Feralas Mission IX: Recover Harpy Screed
  REP_AddQuest(2641, 4, 8, 81865, 75) -- QuestID: 81865 - Feralas Mission X: Moonroot
  REP_AddQuest(2641, 4, 8, 81866, 75) -- QuestID: 81866 - Feralas Mission XI: Greater Moonstone
  REP_AddQuest(2641, 4, 8, 81867, 75) -- QuestID: 81867 - Feralas Mission XII: Greater Moondragon Scales
  REP_AddQuest(2641, 4, 8, 81868, 200) -- QuestID: 81868 - Feralas Mission XIII: Defeat Tyrannikus
  REP_AddQuest(2641, 4, 8, 81870, 75) -- QuestID: 81870 - Feralas Mission XIV: Defeat Alondrius
  REP_AddQuest(2641, 4, 8, 81871, 75) -- QuestID: 81871 - Feralas Mission XV: Defeat Slirena
  REP_AddQuest(2641, 4, 8, 81872, 75) -- QuestID: 81872 - Feralas Mission XVI: Rescue Mellias Earthtender
  REP_AddQuest(2641, 4, 8, 81873, 75) -- QuestID: 81873 - Feralas Mission XVII: Rescue Nerene Brooksinger
  REP_AddQuest(2641, 4, 8, 81874, 75) -- QuestID: 81874 - Feralas Mission XVIII: Rescue Jamniss Treemender
  -- Hinterlands/Feralas
  REP_AddQuest(2641, 4, 8, 82068, 1000) -- QuestID: 82068 - Fight the Nightmare Incursions
end

function REP_InitFactionForGuildOnly()
end
