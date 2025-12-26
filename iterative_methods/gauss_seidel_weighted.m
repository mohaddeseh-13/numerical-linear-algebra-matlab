clc;
clear;
close;
% Define matrix A and vector b
A = [4, 1, -1; -1, 3, 3; 2, 2, 5];
b = [5; -4; 1];

% Set initial guess (usually zeros)
x0 = zeros(3,1);

% Parameters for the iterative method
maxIter = 100;  % Maximum number of iterations
tol = 1e-6;     % Convergence tolerance
w = 1;          % Relaxation parameter (optimal choice, usually 1 for Gauss-Seidel)

% Weighted Gauss-Seidel method
x = x0;
for iter = 1:maxIter
    x_old = x;
    for i = 1:length(x)
        sum1 = A(i,1:i-1) * x(1:i-1);  % Sum of known values
        sum2 = A(i,i+1:end) * x_old(i+1:end);  % Sum of old unknown values
        x(i) = (1-w)*x(i) + w*(b(i) - sum1 - sum2) / A(i,i);  % Update x(i)
    end
    
    % Check for convergence
    if norm(x - x_old, inf) < tol
        disp(['Converged after ', num2str(iter), ' iterations']);
        break;
    end
end

% Display the solution
disp('Solution vector x:');
disp(x);