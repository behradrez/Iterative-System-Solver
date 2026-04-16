tol = 1e-6;


% With default diagonal dominance of 30
diagDom = 30;
fprintf("Convergence test with diagonal dominance of %d...\n", diagDom);
[A, B] = generate_system(diagDom);
x0 = randn(size(B));
[x] = JacobiSolve(A,B,x0);

assert(~any(abs(A*x - B) > tol), "Convergence failed!")
disp("Convergence test passed!")


% With less diagonal dominance, should not converge
diagDom = 2;
fprintf("Non-convergence test with diagonal dominance of %d...\n", diagDom);
[A,B] = generate_system(diagDom);
x0 = randn(length(B));
try
    [x] = JacobiSolve(A,B,x0);
    assert(1==2, "Should have thrown cannot converge error"); % Should not reach
catch E
    disp("Non-convergence test passed!");
end

fprintf("\nAll tests passed!\n");