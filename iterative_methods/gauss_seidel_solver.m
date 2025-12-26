clc;
clear;
close;
A = [-2, 1, 1/2; 1, -2, -1/2; 0, 1, 2];
eig_A = eig(A);
disp('Eigenvalues of A:');
disp(eig_A);

% Define the matrix A and the right-hand side vector B
A = [-2, 1, 1/2; 1, -2, -1/2; 0, 1, 2];
B = [4; -4; 0];

% Set initial guess for the solution
X0 = [0; 0; 0]; % Initial guess for x1, x2, x3

% Number of iterations
num_iter = 100;

% Optimal relaxation parameter w (assuming we use Gauss-Seidel here)
% In this case, we set w = 1 for Gauss-Seidel.
w = 1; 

% Gauss-Seidel iteration
X = X0;
for k = 1:num_iter
    X(1) = (B(1) - A(1,2)*X(2) - A(1,3)*X(3)) / A(1,1);
    X(2) = (B(2) - A(2,1)*X(1) - A(2,3)*X(3)) / A(2,2);
    X(3) = (B(3) - A(3,1)*X(1) - A(3,2)*X(2)) / A(3,3);
end

disp('Solution after Gauss-Seidel:');
disp(X);

% Define matrix A and vector B
A = [-2, 1, 1/2; 1, -2, -1/2; 0, 1, 2];
B = [4; -4; 0];

% Check if A is tridiagonal
disp('Checking if A is tridiagonal...');
if isequal(tril(A, -1), triu(A, 1)) && any(any(A ~= 0))
    disp('A is tridiagonal.');
else
    disp('A is not tridiagonal.');
end

% Check if A is positive definite by computing eigenvalues
eig_A = eig(A);
disp('Eigenvalues of A:');
disp(eig_A);
if all(eig_A > 0)
    disp('A is positive definite.');
else
    disp('A is not positive definite.');
end

% Set initial guess for the solution
X0 = [0; 0; 0]; % Initial guess for x1, x2, x3

% Number of iterations
num_iter = 100;

% Optimal relaxation parameter w (set to 1 for Gauss-Seidel)
w = 1;

% Gauss-Seidel iteration
X = X0;
for k = 1:num_iter
    X(1) = (B(1) - A(1,2)*X(2) - A(1,3)*X(3)) / A(1,1);
    X(2) = (B(2) - A(2,1)*X(1) - A(2,3)*X(3)) / A(2,2);
    X(3) = (B(3) - A(3,1)*X(1) - A(3,2)*X(2)) / A(3,3);
end

disp('Solution after Gauss-Seidel:');
disp(X);