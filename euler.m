function y = euler(system,h,t)
y = zeros(length(system.A),length(t));

y(:,1) = system.y0;

for i = 1:length(t)-1
    y(:,i+1) = (eye(size(system.A))+h*system.A)*y(:,i);
end