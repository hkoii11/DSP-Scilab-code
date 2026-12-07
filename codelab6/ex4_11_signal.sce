clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex4_11_signal.sce");
out_dir = fullfile(script_dir, "rplab6_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

function val = get_x(m)
    nx = [-3, -2, -1, 0, 1];
    xv = [1, 0, -1, 2, 3];
    pos = find(nx == m);
    if isempty(pos) then
        val = 0;
    else
        val = xv(pos);
    end
endfunction

n = -5:3;
y = zeros(n);
for i = 1:length(n)
    nv = n(i);
    xo_n = 0.5 * (get_x(nv) - get_x(-nv));
    xe_n2 = 0.5 * (get_x(nv + 2) + get_x(-(nv + 2)));
    y(i) = -%i * xo_n + xe_n2;
end

y_re = real(y);
y_im = imag(y);

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot([n; n], [zeros(n); y_re], "b", "LineWidth", 2);
plot(n, y_re, "bo", "LineWidth", 2);
plot([-5.5, 3.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Phần thực Re{y(n)}");
title("Bài 4.11: Phần thực Re{y(n)}");
a1 = gca();
a1.data_bounds = [-5.5, -0.3; 3.5, 2.4];

subplot(2, 1, 2);
plot([n; n], [zeros(n); y_im], "r", "LineWidth", 2);
plot(n, y_im, "ro", "LineWidth", 2);
plot([-5.5, 3.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Phần ảo Im{y(n)}");
title("Bài 4.11: Phần ảo Im{y(n)}");
a2 = gca();
a2.data_bounds = [-5.5, -2.4; 3.5, 2.4];

xs2png(f, fullfile(out_dir, "fig_ex4_11.png"));
disp("Saved fig_ex4_11.png in: " + out_dir);
