
% Classical SIR Model 

clear; clc; close all;


N = 1000;       
beta = 0.01;     
gamma = 0.1;    


S0 = 900;
I0 = 100;
R0 = 0;


tspan = [0 150];


sir = @(t,y) [
    -beta*y(1)*y(2)/N;
    beta*y(1)*y(2)/N - gamma*y(2);
    gamma*y(2)
    ];


[t,y] = ode45(sir,tspan,[S0; I0; R0]);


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
title('Classical SIR Model');
legend('Susceptible','Infectious','Recovered','Location','best');
grid on;
set(gca,'FontSize',12);

