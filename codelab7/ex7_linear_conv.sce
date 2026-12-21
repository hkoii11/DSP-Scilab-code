clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex7_linear_conv.sce");
out_dir = fullfile(script_dir, "rplab7_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

function y = lconv_fft(x, h)
    Lx = length(x);
    Lh = length(h);
    N = Lx + Lh - 1;
    x_pad = [x, zeros(1, N - Lx)];
    h_pad = [h, zeros(1, N - Lh)];
    y = ifft(fft(x_pad) .* fft(h_pad));
endfunction

x = [1, 2, -1, 3, 4];
h = [2, -1, 0.5];
y_fft = real(lconv_fft(x, h));
y_ref = convol(x, h);
err = abs(y_fft - y_ref);

disp("y_ref (convol) =");
disp(y_ref);
disp("y_fft (lconv_fft) =");
disp(y_fft);
mprintf("Linear convolution max error = %.3e\n", max(err));

n = 0:(length(y_ref) - 1);
f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot([n; n], [zeros(n); y_ref], "b", "LineWidth", 2);
h_ref = plot(n, y_ref, "bo", "LineWidth", 2);
h_fft = plot(n, y_fft, "rx", "LineWidth", 2);
plot([-0.5, 6.5], [0, 0], "k--");
xgrid();
legend([h_ref, h_fft], ["Hàm convol(x, h)", "Dùng FFT (zero-padding)"]);
xlabel("Chỉ số mẫu n");
ylabel("Biên độ y(n)");
title("Bài 7: So sánh tích chập tuyến tính bằng FFT và hàm convol");
a1 = gca();
a1.data_bounds = [-0.5, -5; 6.5, 9.5];

subplot(2, 1, 2);
plot([n; n], [zeros(n); err], "r", "LineWidth", 2);
plot(n, err, "ro", "LineWidth", 2);
plot([-0.5, 6.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Sai số tuyệt đối |y_fft - y_convol|");
title("Bài 7: Sai số tuyệt đối giữa lconv_fft và convol");
a2 = gca();
a2.data_bounds = [-0.5, 0; 6.5, max([1e-14, max(err) * 1.3])];

xs2png(f, fullfile(out_dir, "fig_ex7_lconv.png"));
disp("Saved fig_ex7_lconv.png in: " + out_dir);