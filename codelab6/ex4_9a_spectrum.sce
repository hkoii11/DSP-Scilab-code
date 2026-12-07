clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_9a_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

w = linspace(-%pi, %pi, 1000);
X = zeros(w);
for n = 0:5
    X = X + exp(-%i * w * n);
end

mag_X = abs(X);
phs_X = atan(imag(X), real(X));

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(w, mag_X, "b", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Biên độ |X(omega)|");
title("Bài 4.9(a): Phổ biên độ của x(n) = u(n) - u(n-6)");
a1 = gca();
a1.data_bounds = [-%pi, 0; %pi, 6.4];

subplot(2, 1, 2);
plot(w, phs_X, "r", "LineWidth", 2);
xgrid();
xlabel("Tần số góc omega (rad/mẫu)");
ylabel("Pha (rad)");
title("Bài 4.9(a): Phổ pha của x(n) (giá trị chính trong [-pi, pi])");
a2 = gca();
a2.data_bounds = [-%pi, -3.5; %pi, 3.5];

xs2png(f, fullfile(out_dir, "fig_ex4_9a.png"));
disp("Saved fig_ex4_9a.png in: " + out_dir);
