clc;
clear;
close;

% Example usage
A = [4, 1; 1, 3];  % Example symmetric positive-definite matrix
b = [1; 2];        % Example right-hand side vector
x0 = [0; 0];       % Initial guess
tol = 1e-6;        % Tolerance for convergence
max_iter = 100;    % Maximum number of iterations

[x, iter] = conjugate_gradient(A, b, x0, tol, max_iter);

disp('Solution:');
disp(x);
disp('Number of iterations:');
disp(iter);

% Conjugate Gradient Method to solve A*x = b
function [x, iter] = conjugate_gradient(A, b, x0, tol, max_iter)
    % A: coefficient matrix
    % b: right-hand side vector
    % x0: initial guess for the solution
    % tol: tolerance for the residual norm
    % max_iter: maximum number of iterations
    
    % Initialize variables
    x = x0;
    r = b - A*x;  % initial residual
    p = r;        % initial search direction
    rsold = r' * r;  % norm of residual squared

    for iter = 1:max_iter
        Ap = A * p;  % matrix-vector multiplication
        alpha = rsold / (p' * Ap);  % step size
        
        % Update the solution
        x = x + alpha * p;
        
        % Update the residual
        r = r - alpha * Ap;
        rsnew = r' * r;
        
        % Check for convergence
        if sqrt(rsnew) < tol
            disp('Converged');
            break;
        end
        
        % Update the search direction using conjugacy
        p = r + (rsnew / rsold) * p;
        rsold = rsnew;
    end
end
