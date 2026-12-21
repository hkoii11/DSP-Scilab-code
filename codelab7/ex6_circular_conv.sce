clear;
clc;
try
    xdel(winsid());
catch
end

script_dir = get_absolute_file_path("ex6_circular_conv.sce");
out_dir = fullfile(script_dir, "rplab7_CO2036");
if ~isdir(out_dir) then
    out_dir = script_dir;
end

function y = cconv_fft(x, h)
    y = ifft(fft(x) .* fft(h));
endfunction

function y = cconv_direct(x, h)
    N = length(x);
    y = zeros(1, N);
    for n = 0:N-1
        acc = 0;
        for m = 0:N-1
            idx = modulo(n - m + N, N) + 1;
            acc = acc + x(m + 1) * h(idx);
        end
        y(n + 1) = acc;
    end
endfunction

g1 = [1, 2, 1, -1];
h1 = [0, 1/3, -1/3, 1/3];
y1_fft = real(cconv_fft(g1, h1));
y1_dir = cconv_direct(g1, h1);
mprintf("Test 1 (N=4) max error = %.3e\n", max(abs(y1_fft - y1_dir)));

x2 = [1, 3, -2, 4, 0, -1, 2, 5];
h2 = [2, -1, 0.5, 1, -3, 2, 1, -0.5];
y2_fft = real(cconv_fft(x2, h2));
y2_dir = cconv_direct(x2, h2);
err2 = abs(y2_fft - y2_dir);

disp("Test 2 (N=8) y2_dir =");
disp(y2_dir);
disp("Test 2 (N=8) y2_fft =");
disp(y2_fft);
mprintf("Test 2 (N=8) max error = %.3e\n", max(err2));

n = 0:7;
f = scf(1);
clf(f);
f.background = color("white");
f.figure_size = [800, 600];

subplot(2, 1, 1);
plot([n; n], [zeros(n); y2_dir], "b", "LineWidth", 2);
h_dir = plot(n, y2_dir, "bo", "LineWidth", 2);
h_fft = plot(n, y2_fft, "rx", "LineWidth", 2);
plot([-0.5, 7.5], [0, 0], "k--");
xgrid();
legend([h_dir, h_fft], ["Tính trực tiếp", "Dùng FFT/IFFT"]);
xlabel("Chỉ số mẫu n");
ylabel("Biên độ y(n)");
title("Bài 6: So sánh tích chập vòng trực tiếp và dùng FFT (N = 8)");
a1 = gca();
a1.data_bounds = [-0.5, min(y2_dir) - 3; 7.5, max(y2_dir) + 11];

subplot(2, 1, 2);
plot([n; n], [zeros(n); err2], "r", "LineWidth", 2);
plot(n, err2, "ro", "LineWidth", 2);
plot([-0.5, 7.5], [0, 0], "k--");
xgrid();
xlabel("Chỉ số mẫu n");
ylabel("Sai số tuyệt đối |y_fft - y_tt|");
title("Bài 6: Sai số tuyệt đối giữa hai phương pháp tính tích chập vòng");
a2 = gca();
a2.data_bounds = [-0.5, 0; 7.5, max([1e-14, max(err2) * 1.3])];

xs2png(f, fullfile(out_dir, "fig_ex6_cconv.png"));
disp("Saved fig_ex6_cconv.png in: " + out_dir);