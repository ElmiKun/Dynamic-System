function dxdt = dc_motor_ode(t, x, params, Vpulse)
    % x(1) = Ia (arus), x(2) = omega (kecepatan sudut)
    Ia    = x(1);
    omega = x(2);

    Ra    = params.Ra;
    La    = params.La;
    Kb    = params.Kb;
    Kt    = params.Kt;
    Jw    = params.Jw;
    zetaW = params.zetaW;

    % ---- Tegangan input berbentuk pulsa ----
    if t <= 1
        V = 0;
    elseif t <= 6
        V = Vpulse;   % +5 V atau -5 V
    else
        V = 0;
    end

    % ---- Persamaan diferensial ----
    dIa_dt    = (1/La) * (V - Ra*Ia - Kb*omega);
    domega_dt = (1/Jw) * (Kt*Ia - zetaW*omega);  % beban Fw = 0

    dxdt = [dIa_dt; domega_dt];
end
