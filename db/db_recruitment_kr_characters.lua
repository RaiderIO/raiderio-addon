--
-- Copyright (c) 2027 by RaiderIO, Inc.
-- All rights reserved.
--
local provider={name=...,data=3,region="kr",date="2027-01-02T06:59:41Z",numCharacters=16497,db={}}
local F

F = function() provider.db["아즈샤라"]={0,"아기딜러","아기배추","아기베어"} end F()

F = nil
RaiderIO.AddProvider(provider)
