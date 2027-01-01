// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
function answer = automatio_ask(question, about, seconds)
    // Answers a question with the help of the web, as a column of lines.
    if argn(2) < 1 then
        error(msprintf(gettext("%s: Wrong number of input argument(s): At least %d expected.\n"), "automatio_ask", 1));
    end
    if argn(2) < 2 then about = ""; end
    if argn(2) < 3 then seconds = 900; end
    rules = [
    "Answer the question below for a person who works with Scilab, as plain text with short lines."
    "Start with the answer in one or two sentences, then the details that matter, then a list of the sources."
    "Use only public web pages. Do not sign in anywhere, do not fill in or send forms, do not send messages and do not change anything."
    "Give the address of the page behind each fact. Give numbers with their unit and the conditions they hold for. Say plainly what you could not find or confirm."
    "Write in the language of the question."];
    answer = automatio_internal_run("automatio_ask", rules, question, about, seconds);
endfunction
