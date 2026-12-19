function out = fit_n_and_area_closest_mean(vf_mm_min, vs_m_min, calibration, L_mm)
% Evaluation of abrasive penetration depth.

%% 1. Operating conditions
if nargin < 1, vf_mm_min = []; end
if nargin < 2, vs_m_min = []; end
if nargin < 3, calibration = []; end
if nargin < 4, L_mm = []; end

if ~isempty(vf_mm_min)
    validateattributes(vf_mm_min, {'numeric'}, {'scalar','finite','positive'});
end
if ~isempty(vs_m_min)
    validateattributes(vs_m_min, {'numeric'}, {'scalar','finite','positive'});
end
if ~isempty(L_mm)
    validateattributes(L_mm, {'numeric'}, {'scalar','finite','positive'});
end

condition = struct('vf_mm_min', vf_mm_min, 'vs_m_min', vs_m_min, ...
    'contactLength_mm', L_mm);

%% 2. Material and wire characteristics
material = struct();
wire = struct();
contactState = [];

%% 3. Calibration of penetration depth
if isempty(calibration)
    % Prepare calibration data using the specified material and wire inputs.
    calibration = [];
end

%% 4. Material removal evaluation
% Establish the local material removal data and the overall removal target.
removalState = [];
removedVolume = [];
targetVolume = [];

%% 5. Penetration depth matching
% Determine the penetration reference from the material removal evaluation.
hn0_um = [];
maxPossiblePenetration_um = [];
relativeError = [];

if ~isempty(hn0_um)
    validateattributes(hn0_um, {'numeric'}, {'scalar','real','finite'});
end

%% 6. Collect the results
out.target = condition;
out.material = material;
out.wire = wire;
out.contactState = contactState;
out.calibration = calibration;
out.removalState = removalState;
out.removedVolume = removedVolume;
out.targetVolume = targetVolume;
out.hn0_um = hn0_um;
out.maxPossiblePenetration_um = maxPossiblePenetration_um;
out.relativeError = relativeError;
end
