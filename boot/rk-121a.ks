//#include "lib/telemetry.ks"
@lazyGlobal off.

local propEngineMod is 0.
local propBlades is 0.

//if not exists("init.ks") { copyPath("0:init", "1:"). }
//runOncePath("init").

// libaries
//for lib in list(
//    "lib/telemetry"
//){ runOncePath(loadScript(lib)). }

//startTelemetry().

lock scaledthrottle to min(ship:control:pilotmainthrottle * 133.33, 100).
lock deployAngle to map(ship:control:pilotmainthrottle, 0, 1, 0, 85).
set propEngineMod to ship:partsnamed("RotorEngine.02")[0]:getmodule("ModuleRoboticServoRotor").
set propBlades to ship:partsnamed("mediumPropeller").

local propBladesMods is list().
for propBlade in propBlades {
    propBladesMods:add(propBlade:getmodule("ModuleControlSurface")).
}

until false {
    propEngineMod:setfield("torque limit(%)", scaledthrottle).
    for propBladeMod in propBladesMods {
        propBladeMod:setfield("deploy angle", deployAngle).
    }
    wait 0.
}

local function map {
    parameter x, in_min, in_max, out_min, out_max.
    return (x - in_min) * (out_max - out_min) / (in_max - in_min) + out_min.
}

