% these are for the smaller scale "fish" model

freq = 5*pi;
j_fins_ampl = 0.2;  
j_b1_ampl = 1.5;
j_b2_ampl = -2.1;
j_b1_phase = pi/2;
j_b2_phase = pi;

ground_damping.Value = 100000;
scaling = 1;

masses = [1 2 5 2]*scaling; % use for scaling the density of the entire body
m_fins = masses(1); % g
m_head = masses(2); % g 
m_mid = masses(3);  % g
m_tail = masses(4); % g

