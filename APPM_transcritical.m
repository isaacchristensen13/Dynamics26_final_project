
mu = 0.01;
gamma = 0.1;


sigma = linspace(0.3, 3, 500);


i_endemic = (mu/(gamma + mu)) .* (1 - 1./sigma);


i_disease_free = zeros(size(sigma));

figure;
hold on;



idx_stable = sigma < 1;
idx_unstable = sigma > 1;

plot(sigma(idx_stable), i_disease_free(idx_stable), ...
    'w-', 'LineWidth', 2);

plot(sigma(idx_unstable), i_disease_free(idx_unstable), ...
    'w--', 'LineWidth', 2);


plot(sigma(idx_stable), i_endemic(idx_stable), ...
    'c--', 'LineWidth', 2);

plot(sigma(idx_unstable), i_endemic(idx_unstable), ...
    'c-', 'LineWidth', 2);


xline(1, 'w:', 'LineWidth', 1.5);

xlabel('Contact number, \sigma');
ylabel('Infected fraction, i^*');
title('Bifurcation Diagram for the SIR Model with Vital Dynamics');

legend('Disease-free (stable)', ...
       'Disease-free (unstable)', ...
       'Endemic (unstable)', ...
       'Endemic (stable)', ...
       '\sigma = 1', ...
       'Location', 'northwest');

grid on;
set(gca, 'Color', 'k', 'XColor', 'w', 'YColor', 'w');
hold off;