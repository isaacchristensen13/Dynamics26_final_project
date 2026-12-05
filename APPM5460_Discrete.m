clear; clc; close all;


alpha = 7.7;       
gamma = 0.1;     
beta = 1.9;       
dt = 0.5;         
N = 100;          


S0 = 99;
I0 = 1;
R0 = 0;


T = 30;                   
numSteps = round(T/dt);   


S = zeros(1, numSteps+1);
I = zeros(1, numSteps+1);
R = zeros(1, numSteps+1);
t = (0:numSteps)*dt;


S(1) = S0;
I(1) = I0;
R(1) = R0;


for n = 1:numSteps
    S(n+1) = S(n)*(1 - alpha*dt*I(n)/N) ...
        + beta*dt*(N - S(n));

    I(n+1) = I(n)*(1 - gamma*dt - beta*dt ...
        + alpha*dt*S(n)/N);

    R(n+1) = R(n)*(1 - beta*dt) ...
        + gamma*dt*I(n);
end


figure;
plot(t, S, 'b-', 'LineWidth', 1.8);
hold on;
plot(t, I, 'r-', 'LineWidth', 1.8);
plot(t, R, 'g-', 'LineWidth', 1.8);

xlabel('Time');
ylabel('Population');
title('Discrete SIR Model with Births and Deaths');
legend('Susceptible', 'Infected', 'Recovered', ...
    'Location', 'northeast');
grid on;
xlim([0 T]);
ylim([0 N]);