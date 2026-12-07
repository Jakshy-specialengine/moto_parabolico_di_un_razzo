function dsdt = equazioni_di_moto_mod_intermedio_V0(~, s, m_0, c_drag, A_cross, rho_0, g_0)
    %risoluzione equazioni di moto per il MODELLO INTERMEDIO V0  
    dsdt = zeros(4,1);
    T_0 = 288.15;                 %Temperatura al suolo (K)
    L = 0.0065;                   %Gradiente termico (K/m)
    R_aria = 287;
    rho = rho_0*(1 - ((L*s(3))/T_0))^((g_0/(R_aria*L)) - 1);
    R_E = 6378*(1e+3);             %raggio della Terra
    g = g_0*(R_E/(s(3)+R_E))^2;
  
    %modulo della velocità:
    v = sqrt(s(2)^2 + s(4)^2);
    
    %i versori della velocità lungo x e y:
    theta = atan2(s(4),s(2));
    v_x_hat = cos(theta);
    v_y_hat = sin(theta);

    %resistenza aerodinamica:
    D = 0.5*rho*(v^2)*A_cross*c_drag;
    dsdt(1) = s(2);
    dsdt(2) = -D*v_x_hat/m_0;
    dsdt(3) = s(4);
    dsdt(4) = -g - D*v_y_hat/m_0;
    
end
