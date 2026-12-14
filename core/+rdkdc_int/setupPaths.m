function paths = setupPaths(repoRoot, ifaceDir, requireIface)
% Add project folders to the MATLAB path
if nargin < 1 || isempty(repoRoot)
    here = fileparts(mfilename('fullpath'));
    repoRoot = fileparts(fileparts(here));
end
if nargin < 2 || isempty(ifaceDir)
    ifaceDir = fullfile(repoRoot, 'course_files');
end
if nargin < 3 || isempty(requireIface)
    requireIface = false;
end

paths = struct( ...
    'repoRoot', repoRoot, ...
    'coreRoot', fullfile(repoRoot, 'core'), ...
    'ikRoot',   fullfile(repoRoot, 'ik'), ...
    'course',   fullfile(repoRoot, 'course_files'), ...
    'rrRoot',   fullfile(repoRoot, 'rr'), ...
    'visRoot',  fullfile(repoRoot, 'visualization'), ...
    'ifaceDir', ifaceDir);

addpath(paths.repoRoot, paths.coreRoot, paths.ikRoot, paths.course, ...
    paths.rrRoot, paths.visRoot, '-begin');

if exist(paths.ifaceDir, 'dir') == 7
    addpath(paths.ifaceDir, '-end');
elseif requireIface
    error('rdkdc_int:InterfaceNotFound', 'ur5_interface directory not found: %s', paths.ifaceDir);
end
end
