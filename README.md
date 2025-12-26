# Numerical Linear Algebra - MATLAB
# جبر خطی عددی - MATLAB

[English](#english) | [فارسی](#فارسی)

---

## English

A collection of MATLAB implementations for numerical methods in linear algebra, focusing on iterative solvers and matrix analysis.

### 📋 Contents

#### Iterative Methods
- **Conjugate Gradient Method** (`conjugate_gradient.m`)
  - Efficient solver for symmetric positive-definite systems
  - Convergence tolerance: 1e-6
  - Example: Solves Ax = b with automatic convergence detection

- **Gauss-Seidel Solver** (`gauss_seidel_solver.m`)
  - Standard Gauss-Seidel iterative method
  - Includes convergence analysis
  - Weighted variant available (`gauss_seidel_weighted.m`)

#### Matrix Analysis
- **Positive Definite Checker** (`check_positive_definite.m`)
  - Eigenvalue-based verification
  - Checks if matrix is positive definite

- **Preconditioned Iterative Solver** (`preconditioned_iterative.m`)
  - Uses diagonal preconditioning (D^{-1/2})
  - Improved convergence for ill-conditioned systems

#### Applications
- **Random Walk Probability** (`random_walk_probability.m`)
  - Calculates probability of reaching left endpoint before right
  - Solves tridiagonal system for random walk on discrete line
  - Configurable parameters: n (number of points), α (left probability)

#### Precision Studies
- **Gaussian Elimination with Rounding** (`gaussian_elimination_rounded.m`)
  - Studies effect of rounding to 4 decimal places
  - Error analysis included

- **Single Precision Solver** (`single_precision_solver.m`)
  - Demonstrates floating-point arithmetic effects
  - Solves Hilbert-like systems in single precision

### 🚀 Usage

#### Example: Conjugate Gradient
```matlab
A = [4, 1; 1, 3];  % Symmetric positive-definite matrix
b = [1; 2];        % Right-hand side
x0 = [0; 0];       % Initial guess
tol = 1e-6;        % Tolerance
max_iter = 100;    % Maximum iterations

[x, iter] = conjugate_gradient(A, b, x0, tol, max_iter);
```

#### Example: Random Walk Probability
```matlab
n = 10;         % Number of points
alpha = 0.5;    % Probability of moving left

% Script automatically solves and displays probabilities
```

### 📊 Features

- ✅ Efficient iterative solvers
- ✅ Convergence analysis
- ✅ Error estimation
- ✅ Numerical stability studies
- ✅ Well-documented code
- ✅ Practical examples included

### 🔧 Requirements

- MATLAB R2016b or later
- No additional toolboxes required

### 📚 Theory

These implementations are based on standard numerical linear algebra techniques:
- **Conjugate Gradient**: O(n²) per iteration, optimal for sparse SPD systems
- **Gauss-Seidel**: Simple iterative method, good for diagonally dominant matrices
- **Preconditioning**: Improves convergence by transforming the system

### 🎯 Applications

Perfect for:
- Scientific computing
- Engineering simulations
- Machine learning optimization
- Computational physics
- Educational demonstrations

---

## فارسی

مجموعه‌ای از پیاده‌سازی‌های MATLAB برای روش‌های عددی در جبر خطی، با تمرکز بر حل‌کننده‌های تکراری و تحلیل ماتریس.

### 📋 محتوا

#### روش‌های تکراری
- **روش گرادیان مزدوج** (`conjugate_gradient.m`)
  - حل‌کننده کارآمد برای سیستم‌های متقارن مثبت معین
  - تلورانس همگرایی: 1e-6
  - مثال: حل Ax = b با تشخیص خودکار همگرایی

- **حل‌کننده گاوس-سایدل** (`gauss_seidel_solver.m`)
  - روش تکراری استاندارد گاوس-سایدل
  - شامل تحلیل همگرایی
  - نسخه وزن‌دار موجود است (`gauss_seidel_weighted.m`)

#### تحلیل ماتریس
- **بررسی مثبت معین بودن** (`check_positive_definite.m`)
  - تأیید بر اساس مقادیر ویژه
  - بررسی مثبت معین بودن ماتریس

- **حل‌کننده تکراری با پیش‌شرط** (`preconditioned_iterative.m`)
  - استفاده از پیش‌شرط قطری (D^{-1/2})
  - بهبود همگرایی برای سیستم‌های بدحالت

#### کاربردها
- **احتمال گام تصادفی** (`random_walk_probability.m`)
  - محاسبه احتمال رسیدن به نقطه پایانی چپ قبل از راست
  - حل سیستم سه‌قطری برای گام تصادفی روی خط گسسته
  - پارامترهای قابل تنظیم: n (تعداد نقاط)، α (احتمال حرکت به چپ)

#### مطالعات دقت
- **حذف گاوس با گرد کردن** (`gaussian_elimination_rounded.m`)
  - مطالعه اثر گرد کردن به ۴ رقم اعشار
  - شامل تحلیل خطا

- **حل‌کننده تک دقت** (`single_precision_solver.m`)
  - نمایش اثرات محاسبات ممیز شناور
  - حل سیستم‌های شبه هیلبرت در دقت تک

### 🚀 نحوه استفاده

#### مثال: گرادیان مزدوج
```matlab
A = [4, 1; 1, 3];  % ماتریس متقارن مثبت معین
b = [1; 2];        % بردار سمت راست
x0 = [0; 0];       % حدس اولیه
tol = 1e-6;        % تلورانس
max_iter = 100;    % حداکثر تکرار

[x, iter] = conjugate_gradient(A, b, x0, tol, max_iter);
```

#### مثال: احتمال گام تصادفی
```matlab
n = 10;         % تعداد نقاط
alpha = 0.5;    % احتمال حرکت به چپ

% اسکریپت به طور خودکار حل و نمایش می‌دهد
```

### 📊 ویژگی‌ها

- ✅ حل‌کننده‌های تکراری کارآمد
- ✅ تحلیل همگرایی
- ✅ تخمین خطا
- ✅ مطالعات پایداری عددی
- ✅ کد مستندسازی شده
- ✅ شامل مثال‌های کاربردی

### 🔧 نیازمندی‌ها

- MATLAB نسخه R2016b یا بالاتر
- نیازی به toolbox اضافی ندارد

### 📚 تئوری

این پیاده‌سازی‌ها بر اساس تکنیک‌های استاندارد جبر خطی عددی هستند:
- **گرادیان مزدوج**: پیچیدگی O(n²) در هر تکرار، بهینه برای سیستم‌های تنک SPD
- **گاوس-سایدل**: روش تکراری ساده، مناسب برای ماتریس‌های قطری غالب
- **پیش‌شرط**: بهبود همگرایی با تبدیل سیستم

### 🎯 کاربردها

مناسب برای:
- محاسبات علمی
- شبیه‌سازی‌های مهندسی
- بهینه‌سازی یادگیری ماشین
- فیزیک محاسباتی
- نمایش‌های آموزشی

---

## 👤 Author / نویسنده

Setayesh Zandi / ستایش زندی

## 📝 License / مجوز

MIT License - Feel free to use for educational purposes

مجوز MIT - آزاد برای استفاده آموزشی

---

*Developed as part of numerical methods coursework*

*توسعه یافته به عنوان بخشی از دوره روش‌های عددی*