% Part A - Numerical Differentiation Under Noise

% Parameters for synthetic signal to try
T = 2*pi;       % Total time interval
dt = 0.001;     % Base sampling step
omega = 2.0;    % Frequency
phi = pi/6;     % Phase
sigma = 0.01;   % Noise standard deviation

t = 0:dt:T;
funct = @(x) sin(omega.*x + phi);
y = generate_data(t, funct ,sigma);
dydt = omega .* cos(omega.*t + phi);

%% Overlaid derivative approximations
figure Name [Plot of forward derivatives]
hold on
grid on
plot(t,dydt,"-","DisplayName","Exact","LineWidth",2)
for subsampling = [30 50 100 500]
    step = subsampling*dt;
    string = sprintf("Forward difference step %.2f",step);
    [dydt_s,t_s] = forward_difference(t,y,subsampling);
    plot(t_s,dydt_s,"DisplayName",string)
end
legend()
xlabel("t")
ylabel("derivative")
%title("Plot of forward derivatives with different step size")

%% loglog error plot
% Compare using L2 norm (squared error)
% We could get the L1 norm using trapz() of absolute value?
regimes = {@forward_difference, @backward_difference, @central_difference};
subsampling = floor(1.5.^(1:18));
diff_norm = zeros(length(regimes),length(subsampling));

step = subsampling.*dt; 
% Compare over the set of regimes
for R = 1:length(regimes)
    % Compare over the set of subsamplings
    for k = 1:length(subsampling)
        [dydt_s,t_s] = feval(regimes{R},t,y,subsampling(k));
        % Now need to somehow find the difference at various points - use
        % linear interpolation
        funct_dydt = @(x) linspaceLinearInterpolate(t_s,dydt_s,x); 
        % Trim to t fit the support of funct_dydt for valid comparison
        bounds = [find(t==t_s(1)),find(t==t_s(end))];
        t_temp = t(bounds(1):bounds(2));
        dydt_temp = dydt(bounds(1):bounds(2));
        %
        diff = funct_dydt(t_temp)-dydt_temp;
        diff_TOT = sqrt(sum(diff.^2));
        % Normalise due to different support sizes
        diff_norm(R,k) = diff_TOT ./ (t_temp(end)-t_temp(1));
    end
end

hold off
figure Name [Plot of log normalised error against log step]
for r = 1:length(regimes)
    loglog(step,diff_norm(r,:),"DisplayName",func2str(regimes{r}))
    hold on
end
grid on
legend("Interpreter","none")
xlabel("step")
ylabel("normalised L2 error")
%title("Plot of log normalised error against log step")
