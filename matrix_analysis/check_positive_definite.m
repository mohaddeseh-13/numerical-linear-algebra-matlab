clc;
clear;
close;
A = [4, 1, -1; -1, 3, 3; 2, 2, 5]; % Matrix A
eig_A = eig(A); % Calculate eigenvalues
disp('Eigenvalues of A:');
disp(eig_A);

% Check if all eigenvalues are positive
if all(eig_A > 0)
    disp('Matrix A is positive definite.');
else
    disp('Matrix A is not positive definite.');
end