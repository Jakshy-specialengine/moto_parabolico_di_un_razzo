function dsdt = equazioni_di_moto_mod_avanzato_V2(t, s, m_0, c_drag, A_cross, rho_0, g_0, R_E, Thrust, m_rate, theta_0)
    %risoluzione equazioni di moto per il MODELLO AVANZATO V2  
    dsdt = zeros(4,1);
    
    T_0 = 288.15;                 %Temperatura al suolo (K)
    L = 0.0065;                   %Gradiente termico (K/m)
    R_aria = 287;
    h = max(0, s(3));
    if h <= 11000
        rho = rho_0 * (1 - (L * h) / T_0)^((g_0 / (R_aria * L)) - 1);
    else
        % Raccordo continuo sopra gli 11 km (stratosfera isoterma a 216.65 K)
        rho_11 = rho_0 * (1 - (L * 11000) / T_0)^((g_0 / (R_aria * L)) - 1);
        rho = rho_11 * exp(-g_0 * (h - 11000) / (R_aria * 216.65));
    end
    
    mu_E = g_0*(R_E^2);           %parametro gravitazionale standard della Terra in m^3/s^2
    
    m_dry = 1200;                 % massa a vuoto tarata per un apogeo di circa 70 km (kg)
    if (m_0 - m_rate * t) > m_dry
        m = m_0 - (m_rate * t);
        T_attuale = Thrust;
    else
        m = m_dry;
        T_attuale = 0;
    end
  
    %modulo della velocità:
    v = sqrt(s(2)^2 + s(4)^2);
    
    %i versori della velocità lungo x e y:
    distanza_lancio = sqrt(s(1)^2 + s(3)^2);
    L_rampa = 15;           % Lunghezza rampa di lancio in metri
    
    % Fase di rampa: direzione bloccata su theta_0 (evita singolarità a v = 0)
    if distanza_lancio < L_rampa || v < 1e-4
        theta = theta_0;
    else
        theta = atan2(s(4), s(2));
    end
    v_x_hat = cos(theta);
    v_y_hat = sin(theta);
    
    %modulo del vettore posizione rispetto al centro della Terra:
    r_x = s(1);             %componente di r lungo x
    r_y = s(3)+R_E;         %componente di r lungo y
    r = [r_x; r_y];         %vettore posizione rispetto al centro della Terra
    
    %componenti della forza di gravità per unità di massa lungo x e y:
    f_grav_x = mu_E*r_x/(norm(r)^3);
    f_grav_y = mu_E*r_y/(norm(r)^3);

    %resistenza aerodinamica:
    D = 0.5*rho*(v^2)*A_cross*c_drag;
    
    dsdt(1) = s(2);
    dsdt(2) = T_attuale*v_x_hat/m - D*v_x_hat/m - f_grav_x;
    dsdt(3) = s(4);
    dsdt(4) = T_attuale*v_y_hat/m - D*v_y_hat/m - f_grav_y;
    
end
