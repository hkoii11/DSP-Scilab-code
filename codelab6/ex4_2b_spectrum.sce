clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_2b_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

A = 1;
a_val = 1;
F = linspace(-3, 3, 1000);
Xa = (2 * a_val * A) ./ (a_val^2 + (2 * %pi * F).^2);
mag_Xa = abs(Xa);
phs_Xa = atan(imag(Xa), real(Xa));

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(F, mag_Xa, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số F (Hz)");
ylabel("Biên độ |Xa(F)|");
title("Bài 4.2(b): Phổ biên độ của xa(t) = A exp(-a|t|) (A = 1, a = 1)");
a1 = gca();
a1.data_bounds = [-3, 0; 3, 2.2];

subplot(2, 1, 2);
plot(F, phs_Xa, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số F (Hz)");
ylabel("Pha (rad)");
title("Bài 4.2(b): Phổ pha của xa(t) = A exp(-a|t|) (A = 1, a = 1)");
a2 = gca();
a2.data_bounds = [-3, -1; 3, 1];

xs2png(f, fullfile(out_dir, "fig_ex4_2b.png"));
disp("Saved fig_ex4_2b.png in: " + out_dir);
