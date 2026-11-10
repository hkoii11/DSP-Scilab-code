x = [1, 1, 2, -3, 2, 1];
h = [1, 1, 0, -1, -1, 1];

N = length(x);
M = length(h);


y_shift = zeros(1, N);

for n = 0 : N-1
    for k = 0 : M-1
        idx_x = pmodulo(n - k, N) + 1; 
        idx_h = k + 1;
        
        y_shift(n + 1) = y_shift(n + 1) + h(idx_h) * x(idx_x);
    end
end

disp("Kết quả tích chập vòng:");
disp(y_shift);


X_matrix = zeros(N, N);
for i = 1 : N
    for j = 1 : N
        idx_circ = pmodulo((i - 1) - (j - 1), N) + 1;
        X_matrix(i, j) = x(idx_circ);
    end
end

disp("Ma trận tuần hoàn X:");
disp(X_matrix);


y_matrix = X_matrix * h';

disp("Kết quả tích chập vòng:");
disp(y_matrix');





energy_x = x.^2;
energy_y = y_shift.^2;


n_idx = 0 : N-1;


subplot(3, 1, 1);
plot2d3(n_idx, x, style=2); 
plot2d(n_idx, x, style=-9);
xtitle("Tín hiệu đầu vào x(n)", "n", "Biên độ");


subplot(3, 1, 2);
plot2d3(n_idx, y_shift, style=5);
plot2d(n_idx, y_shift, style=-9);
xtitle("Kết quả tích chập vòng y(n)", "n", "Biên độ");


subplot(3, 1, 3);
plot2d3(n_idx, energy_x, style=2); 
plot2d(n_idx, energy_x, style=-9);
plot2d3(n_idx, energy_y, style=5);
plot2d(n_idx, energy_y, style=-10);
xtitle("Năng lượng của x(n) [Xanh] và y(n) [Đỏ]", "n", "Biên độ bình phương");
