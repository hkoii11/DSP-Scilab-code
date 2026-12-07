clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex3_1_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phs_X1 = atan(imag(X1), real(X1));

f1 = scf(1);
clf(f1);
f1.background = color("white");
f1.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_X1, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |X1(omega)|");
title("Bài 3.1: Phổ biên độ của x1(n) = (0.1)^n u(n)");
a1 = gca();
a1.data_bounds = [-%pi, 0.85; %pi, 1.15];

subplot(2, 1, 2);
plot(w, phs_X1, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 3.1: Phổ pha của x1(n) = (0.1)^n u(n)");
a2 = gca();
a2.data_bounds = [-%pi, -0.15; %pi, 0.15];

xs2png(f1, fullfile(out_dir, "fig_ex3_x1.png"));
disp("Saved fig_ex3_x1.png in: " + out_dir);
