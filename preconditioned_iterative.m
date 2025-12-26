clc;
clear;
close;
% تعریف ماتریس A و بردار b
A = [3 -1 1; -1 6 3; 1 2 7];
b = [1; 0; 4];

% تعریف ماتریس D (قطری از A)
D = diag(diag(A));

% محاسبه C^-1 = D^-1/2
D_inv_sqrt = diag(1 ./ sqrt(diag(D)));

% تعریف ماتریس C (از داده‌ها)
C = D_inv_sqrt * A;

% حل معادله Ax = b با استفاده از روش‌های تکراری (مثال: Gauss-Seidel)
% این بخش می‌تواند به دلخواه به روش‌های مختلف تکراری تغییر کند
n = length(b);
x = zeros(n, 1);  % بردار جواب اولیه
tolerance = 1e-6;  % دقت مورد نظر
max_iter = 1000;   % حداکثر تعداد تکرارها
iter = 0;

while iter < max_iter
    x_old = x;  % ذخیره مقدار قبلی x
    for i = 1:n
        sum_Ax = A(i, :) * x - A(i, i) * x(i);
        x(i) = (b(i) - sum_Ax) / A(i, i);
    end
    if norm(x - x_old, inf) < tolerance
        break;
    end
    iter = iter + 1;
end

% نمایش جواب
disp('جواب سیستم معادلات:');
disp(x);