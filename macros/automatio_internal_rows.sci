// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
function [values, notes] = automatio_internal_rows(answer, n)
    // Takes the last code block of the answer as rows of n strings and the lines before it as notes.
    fences = grep(answer, "/^\s*```/", "r");
    if size(fences, "*") < 2 then
        error(msprintf("automatio_table: The answer has no table. It says:\n%s\n", strcat(answer, ascii(10))));
    end
    first = fences($ - 1);
    last = fences($);
    notes = stripblanks(answer(1:first - 1), %t);
    while size(notes, "*") > 1 & notes($) == ""
        notes($) = [];
    end
    rows = fromJSON(strcat(answer(first + 1:last - 1), ascii(10)));
    if isempty(rows) then
        values = [];
        return
    end
    if type(rows) <> 10 | size(rows, 2) <> n then
        error(msprintf("automatio_table: The table of the answer does not have %d texts in every row.\n", n));
    end
    values = rows;
endfunction
