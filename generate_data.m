function y = generate_data(t,funct,sigma)
    % Generate y from input t for a function funct with Gaussian noise of stdev
    % sigma
    %
    % t, y have dimension [1,n]
    % sigma is a scalar
    y = zeros(size(t));
    for i = 1:length(t)
        y(i) = funct(t(i)) + normrnd(0,sigma);
    end