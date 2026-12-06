local replicatedstorage = game:GetService("ReplicatedStorage")
local gui = script.Parent
local RCSM = require(replicatedstorage.Modules.RCSMFolder.RCSM)

RCSM.InitGui(gui)

--Rest of the button functioning which you implement, this module is only meant for styling
