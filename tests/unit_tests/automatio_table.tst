// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
// <-- CLI SHELL MODE -->
// <-- NO CHECK REF -->
// The reading of an answer, without the web.
answer = ["Source: https://example.com/metals"; ""; "```json"; "[[""copper"", ""401""],"; "[""titanium"", """"]]"; "```"];
[values, notes] = automatio_internal_rows(answer, 2);
assert_checkequal(values, ["copper", "401"; "titanium", ""]);
assert_checkequal(notes, "Source: https://example.com/metals");
assert_checkequal(strtod(values(:, 2)), [401; %nan]);
assert_checkequal(automatio_internal_rows(["```json"; "[[""a"", ""1""]]"; "```"], 2), ["a", "1"]);
assert_checkequal(automatio_internal_rows(["none"; "```json"; "[]"; "```"], 2), []);
assert_checktrue(execstr("automatio_internal_rows(answer, 3)", "errcatch") <> 0);
assert_checktrue(execstr("automatio_internal_rows(""I found nothing."", 2)", "errcatch") <> 0);
assert_checktrue(execstr("automatio_ask(12)", "errcatch") <> 0);
assert_checktrue(execstr("automatio_ask("" "")", "errcatch") <> 0);
