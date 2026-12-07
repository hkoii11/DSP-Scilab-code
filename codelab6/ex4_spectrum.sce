clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));
mag_H = abs(H);
phs_H = atan(imag(H), real(H));

f3 = scf(3);
clf(f3);
f3.background = color("white");
f3.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_H, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |H(omega)|");
title("Bài 4: Phổ biên độ |H(omega)|");
a5 = gca();
a5.data_bounds = [-%pi, 0.7; %pi, 1.3];

subplot(2, 1, 2);
plot(w, phs_H, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 4: Phổ pha của H(omega)");
a6 = gca();
a6.data_bounds = [-%pi, -0.5; %pi, 0.5];

xs2png(f3, fullfile(out_dir, "fig_ex4_H.png"));
disp("Saved fig_ex4_H.png in: " + out_dir);
