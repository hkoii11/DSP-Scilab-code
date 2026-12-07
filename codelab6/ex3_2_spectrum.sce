clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex3_2_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
phs_X2 = atan(imag(X2), real(X2));

f2 = scf(2);
clf(f2);
f2.background = color("white");
f2.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_X2, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |X2(omega)|");
title("Bài 3.2: Phổ biên độ của x2(n) = delta(n)+delta(n-1)+delta(n-2)+delta(n-3)");
a3 = gca();
a3.data_bounds = [-%pi, 0; %pi, 4.2];

subplot(2, 1, 2);
plot(w, phs_X2, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 3.2: Phổ pha của x2(n) (giá trị chính trong [-pi, pi])");
a4 = gca();
a4.data_bounds = [-%pi, -3.5; %pi, 3.5];

xs2png(f2, fullfile(out_dir, "fig_ex3_x2.png"));
disp("Saved fig_ex3_x2.png in: " + out_dir);
