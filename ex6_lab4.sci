// 1. Initialize input signal and impulse response
x = [1, 2, -3, 2, 1];
h = [1, 0, -1];

// Time vectors for x(n) and h(n)
nx = -2:2;
nh = -1:1;

// 2. Compute convolution using matrix method
N = length(x);
M = length(h);
L = N + M - 1;
H = zeros(L, N);

for i = 1:M
    for j = 1:N
        if i + j - 1 <= L then
            H(i + j - 1, j) = h(i);
        end
    end
end

y_matrix = H * matrix(x', N, 1);

// Print the log exactly as requested (in English)
disp("Convolution using matrix method:");
disp(y_matrix');

// 3. Prepare data for plotting
y = conv(x, h);
ny = nx(1) + nh(1) : nx($) + nh($);
energy = sum(abs(y).^2);
energy_vec = ones(y) * energy;

// 4. Draw the plot and add text on vertices
clf();
plot(ny, y, 'b-o');
plot(ny, energy_vec, 'r--');
a = gca(); // Lấy trục tọa độ hiện tại
a.data_bounds = [-3.5, -6; 3.5, 45]; // Mở rộng trục X (-3.5 đến 3.5) và trục Y (-6 đến 45)

// Loop to display values on each vertex
for k = 1:length(ny)
    // Offset the y-coordinate slightly (+0.2) so the text doesn't overlap the dot
    xstring(ny(k), y(k) + 0.2, string(y(k))); 
end

xtitle("Signal y(n) and discrete energy", "n", "Value");
legend("y(n)", "Energy");
xgrid();
