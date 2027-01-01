// Builds and loads the toolbox as a user does and asks both functions. Run from the folder of the toolbox.
lines(0);
function main()
    exec("builder.sce", -1);
    exec("loader.sce", -1);
endfunction
main();
automatiolib = lib(pwd() + "/macros");
assert_checkequal(automatio_key(), %f);
assert_checktrue(execstr("automatio_ask(""x"")", "errcatch") <> 0);
mprintf("  without a key: %s\n", lasterror());
assert_checktrue(automatio_key("wrong-key"));
assert_checktrue(execstr("automatio_ask(""x"")", "errcatch") <> 0);
mprintf("  with a wrong key: %s\n", lasterror());
automatio_key("test-key");
about = fileinfo(SCIHOME + "/automatio.key");
assert_checkequal(modulo(about(2), 64), 0); // nobody else may read it

question = "Which ODE solver suits a stiff chemical kinetics problem, and why?";
answer = automatio_ask(question, ["ode: lsoda--  at t (=r1), mxstep (=i1) steps"; "needed before reaching tout"]);
assert_checktrue(size(answer, 1) > 3 & size(answer, 2) == 1);
assert_checktrue(grep(answer, "https://") <> []);
mprintf("%s\n", answer(1:3));

[values, notes] = automatio_table("Thermal conductivity of pure copper, aluminium, iron and titanium at 25 degrees Celsius", ["material", "W/(m K)"]);
disp(values);
assert_checkequal(size(values), [4 2]);
assert_checkfalse(or(isnan(strtod(values(:, 2)))));
assert_checktrue(grep(notes, "https://") <> []);
mputl(notes, "out/notes.txt");
if getscilabmode() <> "NWNI" then
    exec("demos/conductivity.dem.sce", -1);
    sleep(1000);
    xs2png(gcf(), "out/chart.png");
    help automatio_table
    sleep(4000);
end
automatio_key("");
assert_checkequal(automatio_key(), %f);
test_run(pwd(), [], ["no_check_error_output"]);
mputl("PASS", "out/pass.txt");
exit(0);
