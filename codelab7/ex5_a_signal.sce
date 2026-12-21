clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex5_a_signal.sce");
out_dir = fullfile(script_dir, "rplab7_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

N = 20;
n = 0:N-1;
x = sin(2 * %pi * 2 * n / N);

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

plot([n; n], [zeros(n); x], "b", "LineWidth", 2);
plot(n, x, "bo", "LineWidth", 2);
plot([-0.5, 19.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Biên độ x(n)");
title("Bài 5(a): Tín hiệu x(n) = sin(2*pi*2*n / 20) với 0 <= n <= 19");
a = gca();
a.data_bounds = [-0.5, -1.2; 19.5, 1.2];

xs2png(f, fullfile(out_dir, "fig_ex5_a.png"));
disp("Saved fig_ex5_a.png in: " + out_dir);