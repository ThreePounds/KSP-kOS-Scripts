//#include init.ks
@lazyGlobal off.
printToTerminal("===spinascent=== V0.0.1").

parameter lastSpinStage is 1.

until ship:stagenum = lastSpinStage {
    printToTerminal("waiting for stage " + ship:stagenum + " to burn out.").
    wait until ship:maxthrust = 0.
    printToTerminal("detected loss of thrust. staging.").
    stage.
}