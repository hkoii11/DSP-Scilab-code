clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_3a_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

tau = 1;
F = linspace(-4, 4, 1001);
Xa = zeros(F);
nz = find(abs(F) > 1e-12);
z0 = find(abs(F) <= 1e-12);
Xa(nz) = tau * (sin(%pi * F(nz) * tau) ./ (%pi * F(nz) * tau)).^2;
Xa(z0) = tau;

mag_Xa = abs(Xa);
phs_Xa = zeros(F);

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(F, mag_Xa, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số F (Hz)");
ylabel("Biên độ |Xa(F)|");
title("Bài 4.3(a): Phổ biên độ của xung tam giác x(t) (tau = 1)");
a1 = gca();
a1.data_bounds = [-4, 0; 4, 1.1];

subplot(2, 1, 2);
plot(F, phs_Xa, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số F (Hz)");
ylabel("Pha (rad)");
title("Bài 4.3(a): Phổ pha của xung tam giác x(t) (tau = 1)");
a2 = gca();
a2.data_bounds = [-4, -1; 4, 1];

xs2png(f, fullfile(out_dir, "fig_ex4_3a.png"));
disp("Saved fig_ex4_3a.png in: " + out_dir);
