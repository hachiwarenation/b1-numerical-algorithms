function V = vandermonde(T,m)
% Returns the Vandermonde matrix V for points T at an order m
% V will be of size [m+1,m+1]
%
% This matrix is used for L2 polynomial fitting of T,Y solving the equation
% V'*V*a = V'*Y 
% The polynomial coefficients given by a are therefore
% a = V'*Y/(V'*V)

V = zeros(length(T),m+1);
for i = 0:m
    V(:,i+1) = T.^i;
end