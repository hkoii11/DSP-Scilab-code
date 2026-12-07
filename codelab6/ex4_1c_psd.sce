clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_1c_psd.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

A = 1;
k = -5:5;
c_k = (2 * A) ./ (%pi * (1 - 4 * k.^2));
P_k = c_k.^2;

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

plot([k; k], [zeros(k); P_k], "b", "LineWidth", 2);
plot(k, P_k, "bo", "LineWidth", 2);
plot([-5.5, 5.5], [0, 0], "k--");
xgrid();
xlabel("Tần số chuẩn hóa F * tau (chỉ số hài k)");
ylabel("Mật độ công suất |c_k|^2 / A^2");
title("Bài 4.1(c): Phổ mật độ công suất |c_k|^2 / A^2 (A = 1, tau = 1)");
a = gca();
a.data_bounds = [-5.5, 0; 5.5, 0.45];

xs2png(f, fullfile(out_dir, "fig_ex4_1c.png"));
disp("Saved fig_ex4_1c.png in: " + out_dir);
