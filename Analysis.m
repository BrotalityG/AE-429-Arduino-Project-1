% AE 429 Arduino Project 1
% Branden Stahl
% 3/19/26

% Initialization
clc; clear; close all;

% Import data
data = readtable('ArduinoProject1_AE429.xlsx');

% Extract columns from data
distance_ft = rmmissing(data.Distance);
dist_data = data.Value;
bg_distRead = dist_data(end);
dist_data(end) = [];
dist_data = dist_data-bg_distRead;
theoretical_dist = 1./power(single(distance_ft), 2);

angles = rmmissing(data.ANGLE);
lightLevels = rmmissing(data.LightLevel);
bg_angleRead = lightLevels(end);
lightLevels(end) = [];
lightLevels = lightLevels - bg_angleRead;
theoretical_angles = cosd(angles);

% Graphing
figure("Name", "Measured Light vs Distance", 'WindowStyle', 'docked', 'Theme', 'Light');
plot(distance_ft, dist_data/max(dist_data), 'LineWidth', 1.5, 'Color', '#fa4848');
hold on; grid on;
plot(distance_ft, theoretical_dist, 'LineStyle', '-.', 'Color', '#fa9b1e');
xlabel('Distance (ft)'); ylabel('Light Intensity');
legend('Recorded Intensity', 'Theoretical Intensity');
title('Light Intensity vs Distance'); xlim([1, 20]); ylim([0, 1]);

figure("Name", "Measured Light vs Angle", 'WindowStyle', 'docked', 'Theme', 'Light');
plot(angles, lightLevels/max(lightLevels), 'LineWidth', 1.5, 'Color', '#fa4848');
hold on; grid on;
plot(angles, theoretical_angles, 'LineStyle', '-.', 'Color', '#fa9b1e');
xlabel('Angle (deg)'); ylabel('Light Intensity');
legend('Recorded Intensity', 'Theoretical Intensity');
title('Light Intensity vs Angles');