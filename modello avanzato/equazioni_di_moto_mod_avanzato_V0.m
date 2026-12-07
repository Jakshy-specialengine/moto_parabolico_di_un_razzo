function dsdt = equazioni_di_moto_mod_avanzato_V0(~, s, m_0, c_drag, A_cross, rho_0, g_0, R_E)
    %risoluzione equazioni di moto per il MODELLO INTERMEDIO V0  
    dsdt = zeros(4,1);
    T_0 = 288.15;                 %Temperatura al suolo (K)
    L = 0.0065;                   %Gradiente termico (K/m)
    R_aria = 287;
    rho = rho_0*(1 - ((L*s(3))/T_0))^((g_0/(R_aria*L)) - 1);
    mu_E = 398600*1e9;          %parametro gravitazionale standard della Terra in m^3/s^2
  
    %modulo della velocità:
    v = sqrt(s(2)^2 + s(4)^2);
    
    %i versori della velocità lungo x e y:
    theta = atan2(s(4),s(2));
    v_x_hat = cos(theta);
    v_y_hat = sin(theta);
    
    %modulo del vettore posizione rispetto al centro della Terra:
    r_x = s(1);             %componente di r lungo x
    r_y = s(3)+R_E;         %componente di r lungo y
    r = [r_x; r_y];      %vettore posizione rispetto al centro della Terra
    
    %componenti della forza di gravità per unità di massa lungo x e y:
    f_grav_x = mu_E*r_x/(norm(r)^3);
    f_grav_y = mu_E*r_y/(norm(r)^3);

    %resistenza aerodinamica:
    D = 0.5*rho*(v^2)*A_cross*c_drag;
    dsdt(1) = s(2);
    dsdt(2) = -D*v_x_hat/m_0 - f_grav_x;
    dsdt(3) = s(4);
    dsdt(4) = -D*v_y_hat/m_0 - f_grav_y;
    
end
