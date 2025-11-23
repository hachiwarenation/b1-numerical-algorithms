function y = linspaceLinearInterpolate(T,Y,t)
    % Returns a linearly interpolating piecewise function y(t) from a set 
    % of ordered datapoints T,Y where T is linearly spaced
    % 
    % If t out-of-bounds, y will take the closest boundary value of Y
    y = zeros(1,length(t));
    for j = 1:length(t)
        if t(j) >= T(1) && t(j) < T(end)
            Dt = T(2)-T(1);
            i = floor((t(j)-T(1))./Dt) + 1; % because MATLAB starts at 1
            y(j) = Y(i) + (Y(i+1)-Y(i))./(T(i+1)-T(i)).*(t(j)-T(i));
        elseif t(j) == T(end)
            y(j) = Y(end);
        elseif t(j) < T(1)
            y(j) = Y(1);
            warning("Extrapolation downwards not supported - input assigned to value for lower bound "+num2str(T(1)))
        else
            y(j) = Y(end);
            warning("Extrapolation upwards not supported - input assigned to value for upper bound "+num2str(T(end)))
        end
    end
end