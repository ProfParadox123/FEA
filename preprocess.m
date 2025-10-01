% Defining geometry 
node = [0;2];   %node 1 is at 0 and node 2 is at 2 
L = node(2)-node(1);  %length of the element

% define relationship between element and node
element = [1 2];

%Defining constants
E = 200e9;
A = pi * 0.01^2;

%Boundary Condition
bcs = [1,0];  % defines displacement at node 1 is 0
forces = [2, 10000]; %force at node 2 is 10kN

%Solving the problem 
K = (A*E/L) * [1 -1; -1 1];   %Stifness matrix
F = zeros(2,1);    %Creating a Global force matrix

%Setting BC at node1
K(1,:) = 0;  % zero out 1st row of k
K(:,1) = 0;  % zero out 1st column of k
K(1,1) = 1;  % set the diagonal to 1
F(1)   = 0;  %Set the corresponding force to the known displacement
F(2) = forces(2); % applying load at node 2
u = K \ F; % formula
disp(u);
sigma = ( E * (u(2)-u(1)) ) /L ;
disp(sigma);