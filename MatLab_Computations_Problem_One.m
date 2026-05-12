R = 0.082054;
% Ideal gas constant is calculated from L·atm/mol·K, unsure if there's a real function for "R"
% (problem a)
M = 400; MW = 28; V = 10; T = 22 + 273;
n = M / MW;
Pa = (n * R * T) / V;

% (problem b)
T = 37 + 273;
Pb = (n * R * T) / V;

% (problem c)
T = 22 + 273; V = 7;
Pc = (n * R * T) / V;

% (problem d)
M = 300; MW = 32; V = 10; T = 18 + 273;
n = M / MW;
Pd = (n * R * T) / V;

% the liters per atm over moles is added within the print, unsure if there's a way to not have to do this
fprintf('(problem a) %.2f atm\n', Pa);
fprintf('(problem b) %.2f atm\n', Pb);
fprintf('(problem c) %.2f atm\n', Pc);
fprintf('(problem d) %.2f atm\n', Pd);