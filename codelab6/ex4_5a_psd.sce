clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_5a_psd.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

N = 8;
n = 0:N-1;
x_n = 2 + 2 * cos(%pi * n / 4) + cos(%pi * n / 2) + 0.5 * cos(3 * %pi * n / 4);

k = 0:N-1;
c_k = zeros(1, N);
for idx = 1:N
    c_k(idx) = (1 / N) * sum(x_n .* exp(-%i * 2 * %pi * k(idx) * n / N));
end
P_k = abs(c_k).^2;
P_k(abs(P_k) < 1e-12) = 0;

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

plot([k; k], [zeros(k); P_k], "b", "LineWidth", 2);
plot(k, P_k, "bo", "LineWidth", 2);
plot([-0.5, 7.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số hài k");
ylabel("Mật độ công suất |c_k|^2");
title("Bài 4.5(a): Phổ mật độ công suất |c_k|^2 (N = 8)");
a = gca();
a.data_bounds = [-0.5, -0.1; 7.5, 4.4];

xs2png(f, fullfile(out_dir, "fig_ex4_5a.png"));
disp("Saved fig_ex4_5a.png in: " + out_dir);
