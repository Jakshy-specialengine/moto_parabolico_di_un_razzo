%modello del moto parabolico di un razzo: MAIN SCRIPT-
%Il progetto ha lo scopo di mostrare come da considerazioni errate si
%possano raggiungere risultati realistici togliendo assunzione dopo
%assunzione e aggiungendo variabili al modello.

%assunzione 1) il razzo è considerato un punto materiale
%assunzione 2) il razzo non è soggetto a momenti di forze 
%assunzione 3) il razzo non è soggetto alla resistenza dell'aria
%assunzione 4) il razzo è soggetto alla sola forza di gravità.
%assunzione 5) la velocità inizale ha componenti non nulle lungo gli assi
%cartesiani "x" e "y". 
%assunzione 6) si assume che il moto avvenga su una superficie
%piatta(affinchè questa assunzione sia valida, bisogna considerare un
%punto di atterraggio non troppo lontano dal punto di partenza).
%assunzione 7) si prende come riferimento il razzo SyLEx di ArianeGroup
%assunzione 8) si assume costante l'accelerazione di gravità
%assunzione 9) si assume che la velocità del vento sia trascurabile

clear, clc

%velocità iniziale in m/s (velocità di SyLEx in t = 5 sec. I valori vengono
%utilizzati servono per migliorare il modello passo dopo passo.

v0_x = 41.5;      %vel. iniziale lungo x
v0_y = 470;       %vel. iniziale lungo y
g_0 = 9.81;       %accelerazione di gravità a quota zero.
diameter = 0.7;   %diametro del razzo
A_cross = pi*(diameter^2);
m_0 = 3300;         %massa totale in kg di SyLEx
c_drag = 0.3;
rho_0 = 1.225;                       %Densità al suolo (kg/m^3)

t_span = 0:0.5:75;
s_0 = [0; v0_x; 0; v0_y];
options = odeset('RelTol',1e-6);
[T,S] = ode45(@(t,s) equazioni_di_moto(t, s, m_0, c_drag, A_cross, rho_0, g_0), t_span, s_0, options);

plot(S(:,1),S(:,3))
ylim([0 inf]);
xlabel('distanza orizzontale(metri)')
ylabel('quota(metri)')






































