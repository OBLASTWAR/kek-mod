-------------------------------------------------
-------------------------------------------------
function ResetMultiplayerOptions()

	-- Default custom civ names
	PreGame.SetLeaderName( 0, "");
	PreGame.SetCivilizationDescription( 0, "");
	PreGame.SetCivilizationShortDescription( 0, "");
	PreGame.SetCivilizationAdjective( 0, "");
	
		-- Default Map Size
	local worldSize = GameInfo.Worlds["WORLDSIZE_SMALL"];
	if(worldSize == nil) then
		worldSize = GameInfo.Worlds()(); -- Get first world size found.
	end
	PreGame.SetRandomWorldSize( false );
	PreGame.SetWorldSize( worldSize.ID );
	PreGame.SetNumMinorCivs( worldSize.DefaultMinorCivs );
	
	-- Default Map Type
	PreGame.SetLoadWBScenario(false);
	PreGame.SetRandomMapScript(false);
	-- kek: the Fish map. From 1.1 on its version is in the file name (VanillaPangaea_v1.1.lua), so take the
	-- newest one in its folder; 1.0 (VanillaPangaea.lua) has none.
	local mapScript = nil;
	local mapVersion = -1;
	for row in GameInfo.MapScripts() do
		local file = string.match(row.FileName or "", "\\Fish Map Script\\VanillaPangaea(.*)%.lua$");
		if(file ~= nil) then
			local major, minor = string.match(file, "^_v(%d+)%.?(%d*)");
			local version = (tonumber(major) or 0) * 1000 + (tonumber(minor) or 0);
			if(version > mapVersion) then
				mapScript = row;
				mapVersion = version;
			end
		end
	end
	if(mapScript ~= nil) then
		PreGame.SetMapScript(mapScript.FileName);
	else
		-- This shouldn't happen.  The backup plan is to find the first map script that supports multiplayer.
		for row in GameInfo.MapScripts{SupportsMultiplayer = 1} do
			PreGame.SetMapScript(row.FileName);
			break;
		end
	end

	-- Default Game Pace
	PreGame.SetGameSpeed(3);

	-- Default Start Era
	PreGame.SetEra(0);

	-- Reset Max Turns
	PreGame.SetMaxTurns(0);

	PreGame.ResetGameOptions();
	PreGame.ResetMapOptions();

	-- Default Map Options: World Age = 3 Billion Years, Sea Level = Low, Resources = Strategic Balance
	PreGame.SetMapOption(1, 1);
	PreGame.SetMapOption(4, 1);
	PreGame.SetMapOption(5, 5);

	-- Default Victory Types: Time off
	PreGame.SetVictory(GameInfo.Victories["VICTORY_TIME"].ID, false);

	-- Default Turn Timer value (relative %, see GAMEOPTION_RELATIVE_TURN_TIMER)
	PreGame.SetPitbossTurnTime(80);

	-- Default Host Private Game
	PreGame.SetPrivateGame(true);

	-- Default Game Options
	if (PreGame.IsHotSeatGame()) then
		PreGame.SetGameOption("GAMEOPTION_DYNAMIC_TURNS", false);
		PreGame.SetGameOption("GAMEOPTION_SIMULTANEOUS_TURNS", false);
	else
		PreGame.SetGameOption("GAMEOPTION_DYNAMIC_TURNS", false);
		PreGame.SetGameOption("GAMEOPTION_SIMULTANEOUS_TURNS", true);
		-- kek: turn timer on by default for online games. Set here instead of the
		-- GameOptions <Default> so it doesn't leak into single player games.
		PreGame.SetGameOption("GAMEOPTION_END_TURN_TIMER_ENABLED", true);
		-- kek: remap vote defaults to Unanimous (5, see MPGameOptions.lua g_RemapVoteValues)
		PreGame.SetGameOption("GAMEOPTION_REMAP_VOTE", 5);
	end

	-- TeamerBalance: every new multiplayer setup starts in Normal KEK (the lobby clears its options there).
	PreGame.SetGameOption("GAMEOPTION_TEAMER_MODE", 0);
end

-------------------------------------------------
-------------------------------------------------

