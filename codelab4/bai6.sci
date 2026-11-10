// A. Phuong phap Gap va Dich
y_conv = convol(h, x);
disp("Ket qua y(n) bang Gap va Dich:");
disp(y_conv);

// B. Phuong phap Ma tran
Lx = length(x); Lh = length(h); Ly = Lx + Lh - 1;
H = zeros(Ly, Lx);
for i = 1:Lx
    H(i:i+Lh-1, i) = h';
end
disp("Ma tran H:");
disp(H);
y_matrix = H * x';
disp("Ket qua y(n) bang Ma tran:");
disp(y_matrix');

// C. Ve do thi x(n), y(n) va Nang luong
n_x = 0:Lx-1;
n_y = 0:Ly-1;
energy_x = x.^2;
energy_y = y_conv.^2;

figure(0); clf();
subplot(2,2,1); 
plot2d3(n_x, x); 
title("Tin hieu x(n)");
a = gca(); a.data_bounds = [min(n_x)-1, min(x)-1; max(n_x)+1, max(x)+1];

subplot(2,2,2); 
plot2d3(n_y, y_conv); 
title("Tin hieu y(n)");
a = gca(); a.data_bounds = [min(n_y)-1, min(y_conv)-1; max(n_y)+1, max(y_conv)+1];

subplot(2,2,3); 
plot2d3(n_x, energy_x); 
title("Nang luong x(n)");
a = gca(); a.data_bounds = [min(n_x)-1, 0; max(n_x)+1, max(energy_x)+2];

subplot(2,2,4); 
plot2d3(n_y, energy_y); 
title("Nang luong y(n)");
a = gca(); a.data_bounds = [min(n_y)-1, 0; max(n_y)+1, max(energy_y)+2];
