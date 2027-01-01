// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
function isSet = automatio_key(key)
    // Keeps the API key in the folder of Scilab of this user. Returns whether there is one, never the key.
    place = SCIHOME + filesep() + "automatio.key";
    if argn(2) > 0 then
        if type(key) <> 10 | size(key, "*") <> 1 then
            error(msprintf(gettext("%s: Wrong type for input argument #%d: A string expected.\n"), "automatio_key", 1));
        end
        key = stripblanks(key, %t);
        if key == "" then
            mdelete(place);
        else
            mputl("", place);
            if getos() <> "Windows" then
                host("chmod 600 """ + place + """"); // only this user reads it
            end
            mputl(key, place);
        end
    end
    isSet = automatio_internal_key() <> "";
endfunction
