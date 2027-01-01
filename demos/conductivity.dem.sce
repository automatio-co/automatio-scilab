// Looks four values up on the web and draws them. Needs an API key and uses credits of its owner.
function demo_conductivity()
    if ~automatio_key() then
        messagebox("This example needs an API key: automatio_key(""..."")", "Automatio", "info");
        return
    end
    [values, notes] = automatio_table("Thermal conductivity of pure copper, aluminium, iron and titanium at 25 degrees Celsius", ["material", "W/(m K)"]);
    mprintf("%s\n", notes);
    figure("Background", -2, "Figure_name", "Automatio");
    bar(strtod(values(:, 2)), 0.6);
    axes = gca();
    axes.x_ticks = tlist(["ticks", "locations", "labels"], (1:size(values, 1))', values(:, 1));
    xtitle("Thermal conductivity at 25 °C, looked up by automatio_table", "", "W/(m K)");
endfunction

demo_conductivity();
clear demo_conductivity;
