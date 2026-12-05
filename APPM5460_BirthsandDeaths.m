
% SIR Model With Births and Deaths

clear; clc; close all;


N = 1000;       
beta = 0.4;     
gamma = 0.1;    
mu = 0.01;      


S0 = 900;
I0 = 100;
R0 = 0;


tspan = [0 500];


sir_vital = @(t,y) [
    mu*N - mu*y(1) - beta*y(1)*y(2)/N;
    beta*y(1)*y(2)/N - (gamma+mu)*y(2);
    gamma*y(2) - mu*y(3)
    ];


[t,y] = ode45(sir_vital,tspan,[S0; I0; R0]);


S = y(:,1);
I = y(:,2);
R = y(:,3);


figure;
plot(t,S,'b','LineWidth',2);
hold on;
plot(t,I,'r','LineWidth',2);
plot(t,R,'g','LineWidth',2);

xlabel('Time');
ylabel('Population');
title('SIR Model With Births and Deaths');
legend('Susceptible','Infectious','Recovered','Location','best');
grid on;
set(gca,'FontSize',12);


% Calculate theoretical endemic equilibrium
R0_basic = beta/(gamma+mu);

if R0_basic > 1
    S_star = N/R0_basic;
    I_star = mu*N/(gamma+mu)*(1-1/R0_basic);
    R_star = gamma*I_star/mu;

    fprintf('Basic reproduction number: %.3f\n',R0_basic);
    fprintf('Endemic equilibrium:\n');
    fprintf('S* = %.3f\n',S_star);
    fprintf('I* = %.3f\n',I_star);
    fprintf('R* = %.3f\n',R_star);
else
    fprintf('Basic reproduction number: %.3f\n',R0_basic);
    fprintf('No positive endemic equilibrium exists.\n');
end
