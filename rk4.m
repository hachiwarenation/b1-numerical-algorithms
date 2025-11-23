function y = rk4(system,h,t)
% Im way too tired to commend this
y = zeros(length(system.A),length(t));

y(:,1) = system.y0;

for i = 1:length(t)-1
    k_1 = system.A * y(:,i);
    k_2 = system.A * (y(:,i) + h*k_1/2);
    k_3 = system.A * (y(:,i) + h*k_2/2);
    k_4 = system.A * (y(:,i) + h*k_3);
    y(:,i+1) = y(:,i) + h/6*(k_1 + 2*k_2 + 2*k_3 + k_4);
end