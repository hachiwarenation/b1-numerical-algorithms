function dpdx = polydiff(p)
% Find the derivative dpdx of a polynomial p

if length(p) == 1 %p is a constant
    dpdx = [0];
else
    indices = fliplr(1:length(p)-1);
    dpdx = p(1:end-1).*indices;
end