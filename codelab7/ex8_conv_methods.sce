clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex8_conv_methods.sce");
out_dir = fullfile(script_dir, "rplab7_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

rand("seed", 42);
x = rand(1, 126);
g = rand(1, 126);

y1 = convol(x, g);

X2 = fft([x, zeros(1, 120)]);
G2 = fft([g, zeros(1, 120)]);
Y2 = X2 .* G2;
y2 = real(ifft(Y2));

X3 = fft([x, zeros(1, 125)]);
G3 = fft([g, zeros(1, 125)]);
Y3 = X3 .* G3;
y3 = real(ifft(Y3));

X4 = fft([x, zeros(1, 130)]);
G4 = fft([g, zeros(1, 130)]);
Y4 = X4 .* G4;
y4 = real(ifft(Y4));

err2 = abs(y2 - y1(1:246));
err3 = abs(y3 - y1);
err4 = abs(y4(1:251) - y1);

mprintf("Method 2 max error (n=0..245) = %.6e\n", max(err2));
mprintf("Method 2 max error (n=0..4)   = %.6e\n", max(err2(1:5)));
mprintf("Method 2 max error (n=5..245) = %.6e\n", max(err2(6:246)));
mprintf("Method 3 max error (n=0..250) = %.6e\n", max(err3));
mprintf("Method 4 max error (n=0..250) = %.6e\n", max(err4));
mprintf("Method 4 tail max  (n=251..255) = %.6e\n", max(abs(y4(252:256))));

f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot(0:245, err2, "r", "LineWidth", 2);
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Sai số |y_2(n) - y_1(n)|");
title("Bài 8: Sai số chồng lấn của Phương pháp 2 (N = 246 < 251)");
a1 = gca();
a1.data_bounds = [0, 0; 245, max(err2) * 1.15];

subplot(2, 1, 2);
h3 = plot(0:250, err3, "b", "LineWidth", 1.5);
h4 = plot(0:250, err4, "g--", "LineWidth", 1.5);
xgrid();
legend([h3, h4], ["Phương pháp 3 (N = 251)", "Phương pháp 4 (N = 256)"]);
xlabel("Chỉ số mẫu n");
ylabel("Sai số tuyệt đối");
title("Bài 8: Sai số của Phương pháp 3 và Phương pháp 4 so với Phương pháp 1");
a2 = gca();
a2.data_bounds = [0, 0; 250, max([1e-13, max(err3)*1.3, max(err4)*1.3])];

xs2png(f, fullfile(out_dir, "fig_ex8_methods.png"));
disp("Saved fig_ex8_methods.png in: " + out_dir);