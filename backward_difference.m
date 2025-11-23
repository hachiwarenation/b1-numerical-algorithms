function [dydt_s,t_s] = backward_difference(t,y,subsampling)
    % Implement backward difference
    % Output has different size to input!!!
    %
    % I know this is basically the same as forward_difference()
    % but it's better than using an "option" as an argument
    k = [1:subsampling:length(t) length(t)];
    t_s = t(k);
    y_s = y(k);
    dydt_s = zeros(1,length(k)-1);
    for i = 1:length(dydt_s)
        dydt_s(i) = (y_s(i+1)-y_s(i))/(t_s(i+1)-t_s(i));
    end
    t_s = t_s(2:end); % Trim to fit dydt_s