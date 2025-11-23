function [dydt_s,t_s] = central_difference(t,y,subsampling)
    % Implement central difference
    % Output has different size to input!!!
    %
    k = [1:subsampling:length(t) length(t)];
    t_s = t(k);
    y_s = y(k);
    dydt_s = zeros(1,length(k)-2);
    for i = 1:length(dydt_s)
        dydt_s(i) = (y_s(i+2)-y_s(i))/(t_s(i+2)-t_s(i));
    end
    t_s = t_s(2:end-1); % Trim to fit dydt_s