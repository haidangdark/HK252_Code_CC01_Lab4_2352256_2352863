// 1. Initialize input signal and impulse response
x = [1, 2, -3, 2, 1];
h = [1, 0, -1, -1, 1];
N = length(x);
n = 0:N-1;

// 2. Circular Convolution using "folding and shifting"
y_shift = zeros(1, N);
for i = 0:N-1
    sum_val = 0;
    for k = 0:N-1
        idx = pmodulo(i - k, N) + 1;
        sum_val = sum_val + h(k + 1) * x(idx);
    end
    y_shift(i + 1) = sum_val;
end

disp("Circular convolution using folding and shifting:");
disp(y_shift);

// 3. Circular Convolution using Matrix method
H = zeros(N, N);
for i = 1:N
    for j = 1:N
        idx = pmodulo(i - j, N) + 1;
        H(i, j) = h(idx);
    end
end

y_matrix = H * matrix(x', N, 1);
disp("Circular convolution using matrix method:");
disp(y_matrix');

// 4. Calculate energy and Plot x(n), y(n), and Energy
energy = sum(abs(y_shift).^2);
energy_vec = ones(y_shift) * energy;

clf();
plot(n, x, 'g-^');          // Plot x(n) in green with triangles
plot(n, y_shift, 'b-o');    // Plot y(n) in blue with circles
plot(n, energy_vec, 'r--'); // Plot Energy in red dashed line

// Expand axes bounds to prevent text cutoff
a = gca();
a.data_bounds = [-0.5, -7; N - 0.5, energy + 10]; 

// Dynamically add text values to avoid overlap
for k = 1:N
    if y_shift(k) >= x(k) then
        // If y is above or equal to x, print y higher and x lower
        xstring(n(k), y_shift(k) + 1.0, "y=" + string(y_shift(k)));
        xstring(n(k), x(k) - 2.0, "x=" + string(x(k)));
    else
        // If x is above y, print x higher and y lower
        xstring(n(k), x(k) + 1.0, "x=" + string(x(k)));
        xstring(n(k), y_shift(k) - 2.0, "y=" + string(y_shift(k)));
    end
end

xtitle("Signals x(n), y(n) and Discrete Energy", "n", "Value / Energy");
legend("x(n)", "y(n)", "Energy of y(n)");
xgrid();
