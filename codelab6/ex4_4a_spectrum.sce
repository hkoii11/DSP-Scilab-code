clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_4a_spectrum.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

N = 6;
x_period = [3, 2, 1, 0, 1, 2];

n = -6:11;
x_n = x_period(modulo(n + 12, N) + 1);

k = 0:5;
n0 = 0:5;
c_k = zeros(1, N);
for idx = 1:N
    c_k(idx) = (1 / N) * sum(x_period .* exp(-%i * 2 * %pi * k(idx) * n0 / N));
end
re_c = real(c_k);
im_c = imag(c_k);
re_c(abs(re_c) < 1e-12) = 0;
im_c(abs(im_c) < 1e-12) = 0;
c_clean = re_c + %i * im_c;

mag_c = abs(c_clean);
phs_c = atan(imag(c_clean), real(c_clean));

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 750];

subplot(3, 1, 1);
plot([n; n], [zeros(n); x_n], "b", "LineWidth", 2);
plot(n, x_n, "bo", "LineWidth", 2);
plot([-6.5, 11.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Biên độ x(n)");
title("Bài 4.4(a): Tín hiệu tuần hoàn x(n) (N = 6)");
a1 = gca();
a1.data_bounds = [-6.5, -0.3; 11.5, 3.4];

subplot(3, 1, 2);
plot([k; k], [zeros(k); mag_c], "b", "LineWidth", 2);
plot(k, mag_c, "bo", "LineWidth", 2);
plot([-0.5, 5.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số hài k");
ylabel("Biên độ |c_k|");
title("Bài 4.4(a): Phổ biên độ |c_k|");
a2 = gca();
a2.data_bounds = [-0.5, -0.1; 5.5, 1.7];

subplot(3, 1, 3);
plot([k; k], [zeros(k); phs_c], "r", "LineWidth", 2);
plot(k, phs_c, "ro", "LineWidth", 2);
plot([-0.5, 5.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số hài k");
ylabel("Pha (rad)");
title("Bài 4.4(a): Phổ pha của c_k");
a3 = gca();
a3.data_bounds = [-0.5, -1; 5.5, 1];

xs2png(f, fullfile(out_dir, "fig_ex4_4a.png"));
disp("Saved fig_ex4_4a.png in: " + out_dir);
