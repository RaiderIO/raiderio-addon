--
-- Copyright (c) 2026 by RaiderIO, Inc.
-- All rights reserved.
--
local provider={name=...,data=3,region="kr",date="2026-12-12T07:04:18Z",numCharacters=19254,db={}}
local F

F = function() provider.db["아즈샤라"]={0,"아기딜러","아기배추","아기베어"} end F()

F = nil
RaiderIO.AddProvider(provider)
