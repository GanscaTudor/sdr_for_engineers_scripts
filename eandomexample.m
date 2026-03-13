clc
clear

L = 100000;
prob00 = 0.95;
prob11 = 0.99;
prob4 = 0.7;

b4 = round(0.5*rand(1,L) + 0.5*prob4);
b4hat = b4;

ind_zero = find(b4 == 0);
ind_one = find(b4 == 1);
ind_flip_zero = find(round(0.5*rand(1,length(ind_zero)) + 0.5 * (1-prob00)) == 1);
ind_flip_one = find(round(0.5*rand(1,length(ind_zero)) + 0.5 * (1-prob11)) == 1);

b4hat(ind_zero(ind_flip_zero)) = 1;
b4hat(ind_one(ind_flip_one)) = 0;

b4error_total = sum(abs(b4-b4hat))/L;
b4error_1 = sum(abs(b4(ind_one) - b4hat(ind_one)))/length(ind_one);
b4error_0 = sum(abs(b4(ind_zero) - b4hat(ind_zero)))/length(ind_zero);

%% 

L = 1000000;
mean_normal = 1; 
stddev_normal = 2;

res_hist = 100;
b_unif = rand(1,L);
b_normal = (stddev_normal*randn(1,L) + mean_normal);
b_rayleigh = (sqrt(randn(1,L).^2 + randn(1,L).^2));

[N_unif, edges_unif] = histcounts(b_unif,res_hist);
N_unif_cum = cumsum(N_unif)./L;
[N_normal, edges_normal] = histcounts(b_normal,res_hist);
N_normal_cum = cumsum(N_normal)./L;
[N_rayl, edges_rayl] = histcounts(b_rayleigh,res_hist);
N_rayl_cum = cumsum(N_rayl)./L;

x_lower = 0.7;
x_upper = 1.0;
unif_ind_range = find((x_lower <= edges_unif) & (edges_unif < x_upper));
normal_ind_range = find((x_lower <= edges_normal) & (edges_normal < x_upper));
rayl_ind_range = find((x_lower <= edges_rayl) & (edges_rayl < x_upper));
prob_unif = sum(N_unif(unif_ind_range))./L;
prob_normal = sum(N_normal(normal_ind_range))./L;
prob_rayl = sum(N_rayl(rayl_ind_range))./L;

%%

% Define simulation parameters
L = 1000000; % Length of data streams
res_hist = 100; % Histogram resolution
cutoff_freq1 = 0.2; % Small passband LPF
cutoff_freq2 = 0.7; % large passband LPF
filt_coeffs1 = firls(13,[0 cutoff_freq1 cutoff_freq1+0.02 1],[1 1 0 0]);
filt_coeffs2 = firls(13,[0 cutoff_freq2 cutoff_freq2+0.02 1],[1 1 0 0]);

x_in = rand(1,L);
y_in = rand(1,L);

filt_output1 = filter(filt_coeffs1,1,(x_in+1j.*y_in));
x_out1 = real(filt_output1);
y_out1 = imag(filt_output1);
filt_output2 = filter(filt_coeffs2,1,(x_in+1j.*y_in));
x_out2 = real(filt_output2);
y_out2 = imag(filt_output2);