NTNeuro = {} --Brains for shit
NTNeuro.Name = "Neurology"
NTNeuro.Version = "1.0.0"
NTNeuro.VersionNum = 010000000
NTNeuro.MinNTVersion = "A1.12.1" --change this on release
NTNeuro.MinNTVersionNum = 01120100 --change this on release
NTNeuro.Path = table.pack(...)[1]

--Register as an expansion after NT loads, and add the update hook to the table
Timer.Wait(function()
	if NTC ~= nil then
		NTC.RegisterExpansion(NTNeuro)
		NTC.AddPreHumanUpdateHook(NTNeuro.PreUpdateHuman)
		NTC.AddHumanUpdateHook(NTNeuro.PostUpdateHuman)
	end
end, 1)

--Load in the script files
Timer.Wait(function()
	if (SERVER or (CLIENT and not Game.IsMultiplayer)) and (NTC == nil) then --check if NT is installed
		print("Error loading NT Neurology: Neurotrauma isn't loaded!")
		return
	end

	--server side scripts
	if SERVER or (CLIENT and not Game.IsMultiplayer) then
		--dofile(NTNeuro.Path .. "/Lua/Scripts/Server/placeholder")
	end

	--client side scripts
	if CLIENT then
		--dofile(NTNeuro.Path .. "/Lua/Scripts/Client/placeholder")
	end
end, 1)
