%modello del moto parabolico di un razzo: MAIN SCRIPT- MODELLO AVANZATO V0
%Il progetto ha lo scopo di mostrare come da considerazioni errate si
%possano raggiungere risultati realistici togliendo assunzione dopo
%assunzione e aggiungendo variabili al modello.

%assunzione 1) il razzo è considerato un punto materiale
%assunzione 2) il razzo non è soggetto a momenti di forze 
%assunzione 4) il razzo è soggetto alla forza di gravità e alla resistenza
%dell'aria
%assunzione 5) la velocità inizale ha componenti non nulle lungo gli assi
%cartesiani "x" e "y". 
%assunzione 6) si prende come riferimento il razzo SyLEx di ArianeGroup
%assunzione 7) si assume che la velocità del vento sia trascurabile

clear, clc

%velocità iniziale in m/s (velocità di SyLEx in t = 5 sec. I valori vengono
%utilizzati servono per migliorare il modello passo dopo passo.

v0_x = 41.5;                %vel. iniziale lungo x
v0_y = 470;                 %vel. iniziale lungo y
g_0 = 9.81;                 %accelerazione di gravità a quota zero.
R_E = 6378*(1e+3);          %raggio della Terra in metri
rho_0 = 1.225;              %Densità al suolo (kg/m^3)
diameter = 0.7;             %diametro del razzo
A_cross = pi*(diameter^2)/4;  %area della sezione del razzo perpendicolare al vento relativo
m_0 = 3300;                 %massa totale in kg di SyLEx
c_drag = 0.3;               %coefficiente di resistenza del razzo

t_span = 0:0.2:75;
s_0 = [0; v0_x; 0; v0_y];
options = odeset('RelTol',1e-6);
[T,S] = ode45(@(t,s) equazioni_di_moto_mod_avanzato_V0(t, s, m_0, c_drag, A_cross, rho_0, g_0, R_E), t_span, s_0, options);

y_max = max(S(:,3));
figure(1)
plot(S(:,1),S(:,3))
xlabel('distanza orizzontale(metri)')
ylabel('quota(metri)')

hold on
u = linspace(0,2*pi,2000); 
x_u = R_E*cos(u);
y_u = R_E*sin(u) - R_E;
plot(x_u, y_u, 'r-')
axis equal
ylim([-10000 2*y_max])
title('traiettoria del razzo sulla superficie della Terra')







































