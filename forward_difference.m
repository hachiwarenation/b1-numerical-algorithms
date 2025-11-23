function [dydt_s,t_s] = forward_difference(t,y,subsampling)
    % Implement forward difference
    % Output has different size to input!!!
    %
    k = [1:subsampling:length(t) length(t)];
    t_s = t(k);
    y_s = y(k);
    dydt_s = zeros(1,length(k)-1);
    for i = 1:length(dydt_s)
        dydt_s(i) = (y_s(i+1)-y_s(i))/(t_s(i+1)-t_s(i));
    end
    t_s = t_s(1:end-1); % Trim to fit dydt_s