function [sys,x0,str,ts] = sf_loi_avant_RP(t,x,u,flag)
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
sizes.NumOutputs     = 2;               % [d1;d2]
sizes.NumInputs      = 6;               % [q1;q2;dq1;dq2;ddq1;ddq2]
sizes.DirFeedthrough = 1;
sizes.NumSampleTimes = 1;
sys = simsizes(sizes);
x0  = [];
str = [];
ts  = [-1 0];                           % période héritée du bloc père
%=============================================================================
function sys = mdlOutputs(t,x,u)
%
q1 = u(1); q2 = u(2); dq1 = u(3); dq2 = u(4); ddq1 = u(5); ddq2 = u(6);
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% À COMPLÉTER À PARTIR D'ICI %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sys DOIT ÊTRE INTIALISÉ AVEC LE CONTENU DU VECTEUR DE SORTIE DU BLOC
% e.g.
sys = [0;0];
%%%%%%%%% MY ADD %%%%%%%%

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

%Block N
N1 = (1/r(i)) * (Jeff(i) / Km_R) * ddq1 + (1/r(i)) * (Beff / Km_R + Kd(i)) * dq1;
N2 = (1/r(i)) * (Jeff(i) / Km_R) * ddq2 + (1/r(i)) * (Beff / Km_R + Kd(i)) * dq2;

%Epsilon
D = [m*q2^2 0;0 m];
B = [2*m*q2*dq1*dq2; -m*q2*dq1^2];
gy = -9.81;
G = -[m*q2*gy*cos(q1); m*gy*sin(q1)];

E1 = (1/Km_R)*r(i)*(B(1) + G(1));
E2 = (1/Km_R)*r(i)*(B(2) + G(2));

sys = [N1+E1;N2+E2];
%%%%%%%% MY ADD END %%%%%%%%
%=============================================================================
