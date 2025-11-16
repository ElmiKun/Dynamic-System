clear; clc; close all;

%% ================== PARAMETER MOTOR (dari Tabel 1) ====================
Ra    = 0.7;          % Ohm
La    = 1.3e-3;       % H
Kb    = 0.14;         % V·s/rad
Kt    = 0.14;         % Nm/A
Jw    = 2.9e-7;       % kg·m^2
zetaW = 0.01;         % Nm·s/rad
rW    = 0.0375;       % m (tidak dipakai karena Fw = 0)

params.Ra    = Ra;
params.La    = La;
params.Kb    = Kb;
params.Kt    = Kt;
params.Jw    = Jw;
params.zetaW = zetaW;
params.rW    = rW;

%% ================== KONDISI AWAL & WAKTU SIMULASI =====================
x0 = [0; 0];          % [Ia(0); omega(0)] = [0;0]
tspan = [0 10];       % simulasi 0 sampai 10 detik

%% ================== SIMULASI 1: PULSA +5 V ============================
Vpulse = 5;           % amplitudo pulsa
[t_pos, x_pos] = ode45(@(t,x) dc_motor_ode(t,x,params,Vpulse), tspan, x0);

Ia_pos    = x_pos(:,1);
omega_pos = x_pos(:,2);
tau_pos   = Kt * Ia_pos;
e_pos     = Kb * omega_pos;

%% ================== SIMULASI 2: PULSA -5 V ============================
Vpulse = -5;          % amplitudo pulsa negatif
[t_neg, x_neg] = ode45(@(t,x) dc_motor_ode(t,x,params,Vpulse), tspan, x0);

Ia_neg    = x_neg(:,1);
omega_neg = x_neg(:,2);
tau_neg   = Kt * Ia_neg;
e_neg     = Kb * omega_neg;

%% ================== PLOT HASIL SIMULASI ===============================

figure;
subplot(3,1,1);
plot(t_pos, tau_pos, 'LineWidth', 2.5); hold on;
plot(t_neg, tau_neg, '--', 'LineWidth', 2);
ylabel('\tau_W (N·m)');
legend('+5 V','-5 V','Location','best');
grid on;
title('Motor Torque vs Time');

subplot(3,1,2);
plot(t_pos, omega_pos, 'LineWidth', 2.5); hold on;
plot(t_neg, omega_neg, '--', 'LineWidth', 2.5);
ylabel('\omega_W (rad/s)');
legend('+5 V','-5 V','Location','best');
grid on;
title('Motor Angular Velocity vs Time');

subplot(3,1,3);
plot(t_pos, e_pos, 'LineWidth', 2.5); hold on;
plot(t_neg, e_neg, '--', 'LineWidth', 2.5);
ylabel('e_a (V)');
xlabel('Time (s)');
legend('+5 V','-5 V','Location','best');
grid on;
title('Back EMF vs Time');
