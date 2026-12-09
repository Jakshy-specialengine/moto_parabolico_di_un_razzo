%modello del moto parabolico di un razzo: MAIN SCRIPT- MODELLO AVANZATO V2
%Il progetto ha lo scopo di mostrare come da considerazioni errate si
%possano raggiungere risultati realistici togliendo assunzione dopo
%assunzione e aggiungendo variabili al modello.

%assunzione 1) il razzo è considerato un punto materiale
%assunzione 2) il razzo non è soggetto a momenti di forze 
%assunzione 3) il razzo è soggetto alla forza di gravità e alla resistenza
%dell'aria
%assunzione 4) si prende come riferimento il razzo SyLEx di ArianeGroup
%assunzione 5) si assume che la velocità del vento sia trascurabile

clear, clc

g_0 = 9.81;                 %accelerazione di gravità a quota zero.
R_E = 6378*(1e3);          %raggio della Terra in metri
rho_0 = 1.225;              %Densità al suolo (kg/m^3)
diameter = 0.7;             %diametro del razzo
A_cross = pi*(diameter^2)/4;  %area della sezione del razzo perpendicolare al vento relativo
m_0 = 3300;                 %massa totale in kg di SyLEx
Thrust = 325000;            %spinta massima del motore
I_sp = 250;                 %impulso specifico in secondi
m_rate = Thrust/(I_sp*g_0); %massa di propellente espulsa per unità di tempo
c_drag = 0.3;               %coefficiente di resistenza del razzo
theta_0 = deg2rad(80);

t_span = [0 450];
s_0 = [0; 0; 0; 0];
options = odeset('RelTol',1e-6);
[T,S] = ode45(@(t,s) equazioni_di_moto_mod_avanzato_V2(t, s, m_0, c_drag, A_cross, rho_0, g_0, R_E, Thrust, m_rate, theta_0), t_span, s_0, options);

[y_max,index_y_max] = max(S(:,3));
figure(1)
plot(S(:,1),S(:,3),'bo')
xlabel('distanza orizzontale(m)')
ylabel('quota(m)')

hold on
u = linspace(0,2*pi,50000)'; 
x_u = R_E*cos(u);
y_u = R_E*sin(u) - R_E;
plot(x_u, y_u, 'r-')
title('traiettoria del razzo sulla superficie della Terra')
xlim([-2*y_max 2*y_max]);
ylim([-2*y_max 2*y_max]);


%Individuazione del punto di atterraggio:
err_vector_x = [];
err_vector_y = [];
x_int_vector = [];
y_int_vector = [];
i_3 = 1;
for i_1 = 1:size(S(:,1),1)
    for i_2 = 1:size(x_u,1)
        err_x = abs(S(i_1,1) - x_u(i_2));
        err_y = abs(S(i_1,3) - y_u(i_2));
        if err_x < 1000 && err_y < 1000 && S(i_1,1) > 100
            err_vector_x(i_3,1) = err_x;
            err_vector_y(i_3,1) = err_y;
            x_int_vector(i_3,1) = S(i_1,1);
            y_int_vector(i_3,1) = S(i_1,3);
            i_3 = i_3 + 1;
        end
    end
end
[~, idx_best] = min(hypot(err_vector_x, err_vector_y));
x_intersezione = x_int_vector(idx_best);
y_intersezione = y_int_vector(idx_best);
plot(x_intersezione, y_intersezione, 'go', 'MarkerSize', 10, 'LineWidth', 2)
plot(S(index_y_max,1), y_max, 'ro', 'MarkerSize', 10, 'LineWidth', 2)
































