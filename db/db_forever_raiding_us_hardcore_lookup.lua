--
-- Copyright (c) 2026 by RaiderIO, Inc.
-- All rights reserved.
--
local provider={["name"]=...,["data"]=2,["region"]="us",["ruleset"]="hardcore",["date"]="2026-12-15T00:00:00Z",["numCharacters"]=0,["recordSizeInBytes"]=4,["surnamePrefixLength"]=2,["encodingOrder"]={1,3,4},["currentRaids"]={{["id"]=249,["mapId"]=249,["name"]="Onyxia's Lair",["shortName"]="ONY",["bossCount"]=1,["ordinal"]=1},{["id"]=3052,["mapId"]=3052,["name"]="The Barrow Deeps",["shortName"]="BD",["bossCount"]=9,["ordinal"]=2},{["id"]=2981,["mapId"]=2981,["name"]="Hyjal Summit",["shortName"]="HS",["bossCount"]=13,["ordinal"]=3}},["previousRaids"]={},["lookup"]={}}
local F

F = function() provider.lookup[1] = "" end F()

F = nil
RaiderIO.AddProvider(provider)
