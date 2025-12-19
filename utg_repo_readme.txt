This readme file is for the repository containing files for the simulation of the undulating tripod gait in the Simulink/Simscape environment.

The two folders in this repo "utg_fish" and "utg_robot" contain files to simulate the model at two different size scales.

1) "utg_fish" is a simulation at the ~10cm / ~10g length and mass scale, of a similar size as real P. senegalus specimens.

2) "utg_robot" is a simulation at the ~40cm / 500g length and mass scale, of a similar size as the physical robot.


FOR BOTH MODELS:

In each folder there are "load_var" files that have the contact parameters for the surface on which the model is walking and "iterative_parameter" files that control the walking gait and inertia of the model. Each folder also has a subfolder "data" in which there are STL files that define the geometry of the body segments and the fin segment. Changing the geometry of the body segments necessitates designing new STL files and then changing the "Rigid Body Transform" blocks within the Simulink model to reflect the new lengths of the segments. The ground contact parameters (coefficient of static and dynamic friction, normal fore and damping) can be changed via the "load_var" files before loading the model or can be changed in the MATLAB workspace if the model is already open.

The user can change the gait parameters via the "iterative_parameter" file. There is one base frequency "freq" that changes the frequency of all the actuators in the model. The amplitude and phase of the head joint (i.e., body joint 1) are controlled by "j_b1_ampl" and "j_b1_phase" in radians; the amplitude and phase of the tail joint (i.e., body joint 2) are controlled by "j_b2_ampl" and "j_b2_phase". The amplitude of the fins can be changed with the "j_fins_ampl" parameter and the initial direction of the fin segment's rotation based on the sign of "j_fins_ampl".

For example, to generate the gait most similar to P. senegalus in the fish-scale model, we would set (as is in the default state of the repository):
freq = 5*pi
j_fins_ampl = 0.2
j_b1_ampl = 1.5
j_b2_ampl = -2.1
j_b1_phase = pi/2
j_b2_phase = pi
scaling = 1
masses = [1 2 5 2]


FOR THE FISH-SCALE MODEL:

The mass of the segments for the fish can be set via the "iterative_parameter" file using "masses" and can be uniformly scaled using "scaling".


FOR THE ROBOT-SCALE MODEL:

The mass of the segments is dominated by robot-relevant elements such as the motors and battery as depicted in this example, the user will need to change the relevant "Solid" blocks within the Simulink model itself. 


OUTPUTS: 
The model outputs a simulation file "out" into the MATLAB workspace with the data to be collected.
