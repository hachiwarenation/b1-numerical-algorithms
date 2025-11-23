% Part C - ODE Prediction (SHO)

% Parameters for synthetic signal to try
T = 3*pi;       % Total time interval
dt = 0.001;     % Base sampling step
omega = 2.0;    % Frequency
phi = pi/6;     % Phase
sol = @(x) sin(omega*x + phi);

% System behaviour
system.y0 = [sin(phi); omega*cos(phi)];
system.A = [0 1; -omega*2 0];

h = logspace(-0.5,-5,16);
y_e = cell(1,length(h));
y_rk4 = cell(1,length(h));
error_E = zeros(1,length(h));
error_RK4 = zeros(1,length(h));
t = cell(1,length(h));
for k = 1:length(h)
    t{k} = 0:h(k):T;
    y_e{k} = euler(system,h(k),t{k});
    y_rk4{k} = rk4(system,h(k),t{k});
    error_E(k) = abs(y_e{k}(1,end) - sol(t{k}(end)));
    error_RK4(k) = abs(y_rk4{k}(1,end) - sol(t{k}(end)));
end

%% Visualiser
figure Name [Visualiser]
grid on
hold on
plot(t{3},y_e{3}(1,:),DisplayName="Euler")
plot(t{1},y_rk4{1}(1,:),DisplayName="RK4")
plot(1:dt:T,sol(1:dt:T),DisplayName="Exact")
legend()

%% Errors
figure Name [Comparing convergence]
loglog(h,error_E,DisplayName="Euler")
hold on
grid on
loglog(h,error_RK4,DisplayName="RK4")
loglog(h,h.^4,"--",DisplayName="h^4")
loglog(h,h,"--",DisplayName="h")
xlabel("h")
ylabel("absolute error")
legend()