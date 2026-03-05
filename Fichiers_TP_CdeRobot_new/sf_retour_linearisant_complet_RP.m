function [sys,x0,str,ts] = sf_retour_linearisant_complet_RP(t,x,u,flag)
% NE PAS MODIFIER CI-DESSOUS ; CF. SEULEMENT mdlOutputs PLUS BAS
%
switch flag,
  case 0,
    [sys,x0,str,ts] = mdlInitializeSizes;
  case 3,
    sys = mdlOutputs(t,x,u);
  case {1,2,4,9}
    sys = [];
  otherwise
    error(['Unhandled flag = ',num2str(flag)]);
end
%=============================================================================
function [sys,x0,str,ts] = mdlInitializeSizes
% NE PAS MODIFIER CI-DESSOUS ; CF. SEULEMENT mdlOutputs PLUS BAS
%
sizes = simsizes;
sizes.NumContStates  = 0;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 2;               % [v1;v2]
sizes.NumInputs      = 10;             
% [q1star;q2star;dq1star;dq2star;ddq1star;ddq2star;q1;q2;dq1;dq2]
sizes.DirFeedthrough = 1;
sizes.NumSampleTimes = 1;
sys = simsizes(sizes);
x0  = [];
str = [];
ts  = [-1 0];                           % période héritée du bloc père
%=============================================================================
function sys = mdlOutputs(t,x,u)
%
q1star = u(1); q2star = u(2); dq1star = u(3); dq2star = u(4);
ddq1star = u(5); ddq2star = u(6);
q1 = u(7); q2 = u(8); dq1 = u(9); dq2 = u(10);
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% À COMPLÉTER À PARTIR D'ICI %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sys DOIT ÊTRE INTIALISÉ AVEC LE CONTENU DU VECTEUR DE SORTIE DU BLOC
% e.g.
sys = [0;0];

%MY ADD

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% INIT %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
r = [1/200; 1/30; 1];
m = 15;
Km_R = 0.3;
Beff = 1/80;
Jm = 1/100;
E1i_O1mi = 1/2; 
Jeff = Jm + m*r.^2;
K = (4 * Jeff) /(Km_R * (E1i_O1mi)^2);
Kd = -Beff / Km_R + (4 / Km_R) * (Jeff / E1i_O1mi);
i=3;

D = [m*q2^2 0;0 m];
B = [2*m*q2*dq1*dq2; -m*q2*dq1^2];
gy = -9.81;
G = -[m*q2*gy*cos(q1); m*gy*sin(q1)];
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% END INIT %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%% PROPORTIONAL ACTION %%%%%%%
Ep1 = K(i)*(q1star - q1);
Ep2 = K(i)*(q2star - q2);

%%%%%%% DERIVATE ACTION %%%%%%%
Ed1 = - Kd(i) * dq1;
Ed2 = - Kd(i) * dq2;

%%%%%%% FEEDFOWARD %%%%%%%
Ff1 = ddq1star + Kd(i)*dq1star;
Ff2 = ddq2star + Kd(i)*dq2star;

%%%%%%% LINEARIZATION %%%%%%%
ddu = [Ep1 + Ed1 + Ff1; Ep2 + Ed2 + Ff2]
u = D * ddu + B + G;

sys = u;
%=============================================================================
