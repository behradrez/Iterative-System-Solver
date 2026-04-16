function [A,B] = generate_system(diagonalDominance)
    n = 1000; %size of problem
    density = 10/n;
    R = sprand(n,n,density); % Random matrix with
    U = triu(R,1); % extract strictly upper triangular part of R (upper part of A)
    L = U'; % Lower part of A
    Dvector = diagonalDominance*(rand(n,1) + 0.1); % Scale to ensure diagonal dominance
    D = spdiags(Dvector,0,n,n); % Diagonal part of A
    A = U + L + D;
    B = sparse(n,1);
    B(n,1) = 1; %right hand vector
end