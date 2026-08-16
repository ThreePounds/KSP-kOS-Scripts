//#include "launch.ks"
//#include "spinascent.ks"
//#include "guidedinsertion.ks"
@lazyGlobal off.

wait until homeConnection:isConnected.

if not exists("init.ks") { copyPath("0:init.ks", "1:"). }
runOncePath("init.ks").

// libaries
for lib in list(
//    "lib/equipment.ks",
//    "lib/navigation.ks"
){ runOncePath(loadScript(lib)). }

// mission scripts
for script in list(
    "launch.ks",
    "spinascent.ks",
    "guidedinsertion.ks"
) loadScript(script).

local missionPhases is list(
    { run launch(3). },
    { run spinascent(2). },
    { run guidedinsertion. }
).

local abortProcedures is lex(
    // list abort procedures here
).

execute(missionPhases, abortProcedures).