// Ask Automatio for Scilab. Copyright (C) 2027 Automatio. MIT, see license.txt.
mode(-1);
lines(0);

function main_builder()
    TOOLBOX_NAME  = "automatio";
    TOOLBOX_TITLE = "Automatio";
    toolbox_dir   = get_absolute_file_path("builder.sce");

    tbx_builder_macros(toolbox_dir);
    if or(getscilabmode() == ["NW";"STD"]) then // Scilab 2026 builds help only in these modes
        tbx_builder_help(toolbox_dir);
    end
    tbx_build_loader(toolbox_dir);
    tbx_build_cleaner(toolbox_dir);
endfunction

main_builder();
clear main_builder;
