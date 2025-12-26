clc;
close;
clear;
% این کد احتمال رسیدن به نقطه انتهایی چپ قبل از انتهای راست
% در یک پیاده روی تصادفی روی یک خط با n+1 نقطه را محاسبه می کند.
% تنظیم تعداد نقاط و احتمال حرکت به چپ
n = 10; 
alpha = 0.5; 

% ایجاد ماتریس A (ماتریس سه قطری)
A = diag(ones(n-1,1)) - diag(alpha*ones(n-2,1),-1) - diag((1-alpha)*ones(n-2,1),1);

% ایجاد بردار سمت راست b
b = [alpha; zeros(n-2,1)];

% حل سیستم معادلات خطی
probabilities = A\b;

% نمایش نتایج
disp(['احتمال ها برای n = ', num2str(n), ' و alpha = ', num2str(alpha), ':']);
disp(probabilities);

% محاسبه احتمال ها برای مقادیر مختلف n و alpha
n_values = [10, 50, 100];
alpha_values = [0.3, 0.5, 0.7];

for i = 1:length(n_values)
    for j = 1:length(alpha_values)
        n = n_values(i);
        alpha = alpha_values(j);
        
        % ایجاد ماتریس A (ماتریس سه قطری)
        A = diag(ones(n-1,1)) - diag(alpha*ones(n-2,1),-1) - diag((1-alpha)*ones(n-2,1),1);

        % ایجاد بردار سمت راست b
        b = [alpha; zeros(n-2,1)];

        % حل سیستم معادلات خطی
        probabilities = A\b;

        % نمایش نتایج
        disp(['احتمال ها برای n = ', num2str(n), ' و alpha = ', num2str(alpha), ':']);
        disp(probabilities);
    end
end