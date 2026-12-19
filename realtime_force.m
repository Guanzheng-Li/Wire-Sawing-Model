function out = realtime_force()
% Evaluation of mean and time-dependent cutting forces.

%% 1. Operating conditions
% Columns: feed speed (mm/min), wire speed (m/min),
% reciprocation period (s), and contact length (mm).
conditions = [];
machine = struct();

% Time-history inputs for a selected cutting condition.
historyCase = [];
historyDuration_s = [];
historyStep_s = [];

if isempty(conditions)
    conditions = zeros(0, 4);
else
    validateattributes(conditions, {'numeric'}, {'2d','real','finite','positive','ncols',4});
end

%% 2. Prepare the cutting conditions
nCases = size(conditions, 1);
depthValues = nan(nCases, 1);
meanForces = nan(nCases, 4);
caseResults = repmat(struct('condition', [], 'depth', [], ...
    'motion', [], 'forces', []), nCases, 1);
calibration = [];

%% 3. Penetration depth and mean cutting forces
for i = 1:nCases
    condition = struct('vf_mm_min', conditions(i, 1), ...
        'vs_m_min', conditions(i, 2), 'tr_s', conditions(i, 3), ...
        'contactLength_mm', conditions(i, 4));

    depth = fit_n_and_area_closest_mean(condition.vf_mm_min, ...
        condition.vs_m_min, calibration, condition.contactLength_mm);
    calibration = depth.calibration;

    % Evaluate the wire motion for the current condition.
    motion = [];

    % Evaluate the normal and directional force components.
    forceComponents = [];

    if ~isempty(depth.hn0_um)
        depthValues(i) = depth.hn0_um;
    end
    if ~isempty(forceComponents)
        validateattributes(forceComponents, {'numeric'}, {'vector','numel',4,'real','finite'});
        meanForces(i, :) = forceComponents(:).';
    end

    caseResults(i).condition = condition;
    caseResults(i).depth = depth;
    caseResults(i).motion = motion;
    caseResults(i).forces = forceComponents;
end

%% 4. Summarize the mean force results
summary = array2table([conditions, depthValues, meanForces], ...
    'VariableNames', {'vf_mm_min','vs_m_min','tr_s','contactLength_mm', ...
    'hn0_um','Fcn_N','Fctx_N','Fcty_N','Fctz_N'});

%% 5. Time-dependent cutting forces
history = table();
if ~isempty(historyDuration_s) || ~isempty(historyStep_s)
    validateattributes(historyDuration_s, {'numeric'}, {'scalar','real','finite','positive'});
    validateattributes(historyStep_s, {'numeric'}, {'scalar','real','finite','positive'});
    validateattributes(historyCase, {'numeric'}, {'scalar','integer','>=',1,'<=',nCases});

    selectedCase = caseResults(historyCase);
    time_s = (0:historyStep_s:historyDuration_s).';

    % Evaluate the four force components over the selected time interval.
    historyForces = [];

    if ~isempty(historyForces)
        validateattributes(historyForces, {'numeric'}, ...
            {'2d','real','finite','nrows',numel(time_s),'ncols',4});
        history = array2table([time_s, historyForces], ...
            'VariableNames', {'t_s','Fcn_N','Fctx_N','Fcty_N','Fctz_N'});
    end
end

%% 6. Collect the results
out.machine = machine;
out.summary = summary;
out.caseResults = caseResults;
out.history = history;
end
