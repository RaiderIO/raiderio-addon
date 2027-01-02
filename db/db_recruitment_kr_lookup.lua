--
-- Copyright (c) 2027 by RaiderIO, Inc.
-- All rights reserved.
--
local provider={name=...,data=3,region="kr",date="2027-01-02T06:59:41Z",numCharacters=16497,lookup={},recordSizeInBytes=2,encodingOrder={0,1,3}}
local F

-- chunk size: 6
F = function() provider.lookup[1] = "t\29t\29t\29" end F()

F = nil
RaiderIO.AddProvider(provider)
