clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_9g_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
X = -2 * exp(%i * 2 * w) - exp(%i * w) + exp(-%i * w) + 2 * exp(-%i * 2 * w);

re_X = real(X);
im_X = imag(X);
re_X(abs(re_X) < 1e-12) = 0;
im_X(abs(im_X) < 1e-12) = 0;

mag_X = abs(re_X + %i * im_X);
phs_X = atan(im_X, re_X);

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_X, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |X(omega)|");
title("Bài 4.9(g): Phổ biên độ của x(n) = {-2, -1, 0, 1, 2}");
a1 = gca();
a1.data_bounds = [-%pi, 0; %pi, 6.0];

subplot(2, 1, 2);
plot(w, phs_X, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 4.9(g): Phổ pha của x(n) = {-2, -1, 0, 1, 2}");
a2 = gca();
a2.data_bounds = [-%pi, -2.0; %pi, 2.0];

xs2png(f, fullfile(out_dir, "fig_ex4_9g.png"));
disp("Saved fig_ex4_9g.png in: " + out_dir);
