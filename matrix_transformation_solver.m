clc;
clear;
close;
% تعریف ماتریس ضرایب A و بردار نتایج b
A = [10, -1, 0;
    -1, 10, -2;
    0, -3, 10];

b = [9; 7; 6];

% یافتن ماتریس D که شامل مقادیر قطری A است
D = diag(diag(A));

% محاسبه C^{-1} = D^{-1/2}
C_inv = inv(sqrt(D));

% اعمال این تبدیل به سیستم معادلات
A_transformed = C_inv * A;
b_transformed = C_inv * b;

% حل سیستم معادلات A_transformed * X = b_transformed
X = A_transformed \ b_transformed;

% نمایش نتیجه
disp('مقادیر X:');
disp(X);