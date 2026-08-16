//#include init.ks
@lazyGlobal off.
printToTerminal("===guidedinsertion=== V0.0.0").

local targetAltitude is body("Kerbin"):atm:height.
wait until ship:altitude > targetAltitude.
rcs on.
deployAntennas().
local targetDir is vxcl(up:vector, ship:velocity:orbit).
lock steering to targetDir.
wait until ship:verticalspeed < 0.
stage.

function deployAntennas {
    local antennaMods is list().
    for antennaPart in ship:partsnamed("Kerbalism-Antenna") {
    antennaMods:add(antennaPart:getmodule("ModuleDeployableAntenna")).
    }
    for antennaMod in antennaMods {
        antennaMod:doevent("extend antenna").
    }
}

wait until ship:maxthrust = 0.
stage.