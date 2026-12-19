function result = wire_bow_sweep_realtime_velocity_HD()
% Evaluation of wire-bow deformation and three-dimensional saw marks.

%% 1. Geometry and loading conditions
geometry = struct();
cuttingCondition = struct();
cuttingForces = [];

%% 2. Wire-bow deformation
% Establish the reference shape and its response to the cutting loads.
referenceShape = [];
loadedShape = [];

%% 3. Contact region
% Identify the contact portion of the wire shape for surface formation.
contactShape = [];

%% 4. Time-dependent lateral motion
time_s = [];
lateral_um = [];
feed_um = [];

motionHistory = table();
if ~isempty(time_s) || ~isempty(lateral_um) || ~isempty(feed_um)
    motionHistory = table(time_s(:), lateral_um(:), feed_um(:), ...
        'VariableNames', {'t_s','Y_um','Z_um'});
end

%% 5. Swept surface
% Establish the three-dimensional coordinates from the shape and motion.
X_um = [];
Y_um = [];
Z_um = [];
PV_um = [];

hasSurface = ~isempty(X_um) || ~isempty(Y_um) || ~isempty(Z_um);
if hasSurface
    validateattributes(X_um, {'numeric'}, {'2d','nonempty','real','finite'});
    validateattributes(Y_um, {'numeric'}, {'2d','nonempty','real','finite'});
    validateattributes(Z_um, {'numeric'}, {'2d','nonempty','real','finite'});

    % Organize coordinate vectors or grids for display.
    if isvector(X_um) && isvector(Z_um)
        [X_um, Z_um] = meshgrid(X_um, Z_um);
    end
    if ~isequal(size(X_um), size(Y_um), size(Z_um))
        error('The surface coordinate grids must have matching dimensions.');
    end
    if any(size(Y_um) < 2)
        error('The surface requires a two-dimensional coordinate grid.');
    end
end

%% 6. Collect the results
result.geometry = geometry;
result.condition = cuttingCondition;
result.forces = cuttingForces;
result.referenceShape = referenceShape;
result.loadedShape = loadedShape;
result.contactShape = contactShape;
result.history = motionHistory;
result.PV_um = PV_um;
result.surface = struct('X_um', X_um, 'Y_um', Y_um, 'Z_um', Z_um);

%% 7. Three-dimensional surface visualization
if hasSurface
    figure('Name', 'Three-Dimensional Saw Mark');
    surf(X_um, Z_um, Y_um);
    xlabel('X (\mum)');
    ylabel('Z (\mum)');
    zlabel('Y (\mum)');
    colorbar;
    view(3);
    axis tight;
end
end
