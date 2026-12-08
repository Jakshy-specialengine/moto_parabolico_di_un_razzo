%modello del moto parabolico di un razzo: MAIN SCRIPT- MODELLO AVANZATO V1
%Il progetto ha lo scopo di mostrare come da considerazioni errate si
%possano raggiungere risultati realistici togliendo assunzione dopo
%assunzione e aggiungendo variabili al modello.

%assunzione 1) il razzo è considerato un punto materiale
%assunzione 2) il razzo non è soggetto a momenti di forze 
%assunzione 4) il razzo è soggetto alla forza di gravità e alla resistenza
%dell'aria
%assunzione 5) si prende come riferimento il razzo SyLEx di ArianeGroup
%assunzione 6) si assume che la velocità del vento sia trascurabile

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
v0 = 0.1;
v0_x = v0*cos(theta_0);
v0_y = v0*sin(theta_0);

t_span = 0:5:450;
s_0 = [0; v0_x; 0; v0_y];
options = odeset('RelTol',1e-6);
[T,S] = ode45(@(t,s) equazioni_di_moto_mod_avanzato_V1(t, s, m_0, c_drag, A_cross, rho_0, g_0, R_E, Thrust, m_rate), t_span, s_0, options);

y_max = max(S(:,3));
figure(1)
plot(S(:,1),S(:,3),'bo')
xlabel('distanza orizzontale(m)')
ylabel('quota(m)')

hold on
u = linspace(0,2*pi,2000); 
x_u = R_E*cos(u);
y_u = R_E*sin(u) - R_E;
plot(x_u, y_u, 'r-')
title('traiettoria del razzo sulla superficie della Terra')
axis equal
ylim([-R_E/10 2*y_max])






































