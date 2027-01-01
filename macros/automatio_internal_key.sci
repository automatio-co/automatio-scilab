// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
function key = automatio_internal_key()
    // The variable of the system first, then the file of automatio_key.
    key = getenv("AUTOMATIO_API_KEY", "");
    place = SCIHOME + filesep() + "automatio.key";
    if key == "" & isfile(place) then
        key = stripblanks(strcat(mgetl(place)), %t);
    end
endfunction
