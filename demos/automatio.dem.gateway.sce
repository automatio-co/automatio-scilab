function subdemolist = demo_gateway()
    demopath = get_absolute_file_path("automatio.dem.gateway.sce");
    subdemolist = ["Values from the web as a bar chart", "conductivity.dem.sce"];
    subdemolist(:, 2) = demopath + subdemolist(:, 2);
endfunction

subdemolist = demo_gateway();
clear demo_gateway;
