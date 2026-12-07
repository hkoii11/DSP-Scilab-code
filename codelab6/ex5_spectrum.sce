clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex5_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
H5 = 1 + exp(-%i * w);
X5 = 1 ./ (1 - 0.5 * exp(-%i * w));
Y5 = H5 .* X5;
mag_Y5 = abs(Y5);
phs_Y5 = atan(imag(Y5), real(Y5));

f4 = scf(4);
clf(f4);
f4.background = color("white");
f4.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_Y5, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |Y(omega)|");
title("Bài 5: Phổ biên độ |Y(omega)|");
a7 = gca();
a7.data_bounds = [-%pi, 0; %pi, 4.2];

subplot(2, 1, 2);
plot(w, phs_Y5, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 5: Phổ pha của Y(omega)");
a8 = gca();
a8.data_bounds = [-%pi, -2.0; %pi, 2.0];

xs2png(f4, fullfile(out_dir, "fig_ex5_Y.png"));
disp("Saved fig_ex5_Y.png in: " + out_dir);
