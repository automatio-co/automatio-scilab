// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
function [values, notes] = automatio_table(question, columns, seconds)
    // Looks values up on the web. values: a matrix of strings, one column for each of columns. notes: where they come from.
    if argn(2) < 2 then
        error(msprintf(gettext("%s: Wrong number of input argument(s): At least %d expected.\n"), "automatio_table", 2));
    end
    if argn(2) < 3 then seconds = 900; end
    if type(columns) <> 10 then
        error(msprintf(gettext("%s: Wrong type for input argument #%d: A string expected.\n"), "automatio_table", 2));
    end
    n = size(columns, "*");
    rules = [
    "Look up the values asked for below. They are read by a program."
    "Use only public web pages. Do not sign in anywhere, do not fill in or send forms, do not send messages and do not change anything."
    "First write short notes as plain text: the address of the page behind the values, the conditions they hold for, and what you could not find or confirm."
    "Then end with one code block of the kind json and nothing after it. It holds one array with an array for each row."
    msprintf("Each row has exactly %d strings, in this order: %s.", n, strcat(columns(:)', "; "))
    "Write a number as digits with a decimal point, without its unit, spaces or signs for thousands. Write an empty string for a value you did not find. Never guess one."];
    answer = automatio_internal_run("automatio_table", rules, question, "", seconds);
    [values, notes] = automatio_internal_rows(answer, n);
endfunction
