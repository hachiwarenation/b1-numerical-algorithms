% Part B - Polynomial regression & conditioning

% Parameters for synthetic signal to try
T = 2*pi;       % Total time interval
dt = 0.001;     % Base sampling step
omega = 2.0;    % Frequency
phi = pi/6;     % Phase
sigma = 0.01;   % Noise standard deviation

seed = 12233344;
rng(seed,"twister");

t = 0:dt:T;
funct = @(x) sin(omega.*x + phi);
y_true = funct(t);
dydt_true = omega .* cos(omega.*t + phi);

n_samples = 16;
% Produce random sampling candidates
sampling = randi(length(t),1,n_samples);
t_sampled = t(sampling);

% Linearly spaced samples
% t_sampled = linspace(0,n_samples,T);

y_sampled = generate_data(t_sampled, funct ,sigma);


%% Conditioning

M = 1:10;
condition = zeros(1,m);

for m = M
    V = vandermonde(t_sampled,m);
    condition(m) = cond(V'*V);
end

figure Name [Plot of condition number against degree]
semilogy(M,condition)
grid on
xlabel("degree")
ylabel("condition number")

%% Estimating derivatives from polyfit
M = 3:3:12;
DPDT = zeros(length(t),length(M));
for k = 1:length(M)
    p = polyfit(t_sampled,y_sampled,M(k));
    dpdt = polydiff(p);
    DPDT(:,k) = polyval(dpdt,t);
end

figure Name [Plot of guessed derivatives]
grid on
hold on
plot(t,dydt_true,DisplayName="True derivative")
for k = 1:length(M)
    string = "Guess from polynomial degree "+num2str(M(k));
    plot(t,DPDT(:,k),DisplayName=string)
end
xlabel("t")
ylabel("derivative")
legend()
axis([0 2*pi -5 5])

%% Error in derivatives from polyfit

M = 1:15;
error_TOT = zeros(1,length(M));
for k = 1:length(M)
    p = polyfit(t_sampled,y_sampled,M(k));
    dpdt = polydiff(p);
    errors = polyval(dpdt,t)-dydt_true;
    error_TOT(k) = sqrt(sum(errors.^2));
    % Normalise in order to fit with previous L2 calculations
    error_TOT(k) = error_TOT(k)./(t(5500)-t(200));
end

figure Name [Plot of L2 error vs derivatives]
semilogy(M,error_TOT)
grid on
xlabel("t")
ylabel("L2 error")

%% Comparison to central difference

[dydt_s,t_s] = central_difference(t,y,100);
funct_dydt = @(x) linspaceLinearInterpolate(t_s,dydt_s,x);
% Trim to t fit the support of funct_dydt for valid comparison
bounds = [find(t==t_s(1)),find(t==t_s(end))];
t_temp = t(bounds(1):bounds(2));
dydt_temp = dydt(bounds(1):bounds(2));
diff = funct_dydt(t_temp)-dydt_temp;
diff_TOT = sqrt(sum(diff.^2));
% Normalise due to different support sizes
diff_norm = diff_TOT ./ (t_temp(end)-t_temp(1));

disp(diff_norm)
disp(error_TOT(6:9))