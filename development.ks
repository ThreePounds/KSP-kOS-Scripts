local myfile is "diagnostics.txt".
for i in range(0, ship:parts:length){
    local shippart is ship:parts[i].
    log "[" + i + "] - " + shippart:name to myfile.
    for j in range(0, shippart:modules:length){
        local shippartmodule is shippart:getmodulebyindex(j).
        log "[" + i + "." + j + "]" + shippartmodule:name to myfile.
        log shippartmodule:allevents to myfile.
    }
}
copyPath(myfile, "0:").