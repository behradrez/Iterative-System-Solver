function [x] = JacobiSolve(A,B,x0)
    % Initialize output param    
    x = x0; 

    % Tolerance and max loop params
    tol = 1e-8;
    max_iter = 1000;

    % Decompose A matrix into required components
    M = diag(diag(A));
    N = -(A - M);

    for iter_count = 1:max_iter
        % Solve system for new x vector
        new_x = M \ (N * x + B);
         
        % Convergence condition based on change in x
        err = norm(new_x-x, inf);
        if err < tol
            fprintf("Converged at iteration %d\n", iter_count);
            x = new_x;
            return;
        end
        
        % Save x for next iteration
        x = new_x;
    end

    % If max iterations reached and not converged, throw error
    assert(err < tol, "Convergence failed!");
end