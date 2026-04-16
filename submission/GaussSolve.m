function [x] = GaussSolve(A,B,x0)
    % Initialize output param
    x = x0; 
    
    % Tolerance and max loop params
    tol = 1e-8;
    max_iter = 1000;
    
    % Get matrix diagonal, upper, lower parts
    D = diag(diag(A));
    L = tril(A, -1);
    U = triu(A, 1);
    
    % Compose M, N components for Gauss-Seidel
    M = D + L;
    N = -U;

    for iter_count = 1:max_iter
        % Solve system of equation for new X
        new_x = M \ (N*x + B);
        
        % Convergence check based on amount change in x
        err = norm(new_x - x, inf);
        if err < tol
            x = new_x;
            fprintf("Converged at iteration %d\n", iter_count);
            return;
        end

        % Save x for next iteration
        x = new_x;
    end

    % If max_iter reached and last change in x still significant, then
    % convergence failed
    assert(err < tol, "Failed to converge!");    
end