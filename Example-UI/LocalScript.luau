local replicatedstorage = game:GetService("ReplicatedStorage")
local gui = script.Parent
local RCSM = require(replicatedstorage.Modules["RCSM-v1.0.0-alpha.1"]["RCSM"])

RCSM.InitGui(gui)

--Rest of the button functioning which you implement, this module is only meant for styling
