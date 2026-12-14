function paths = setupPaths(repoRoot, ifaceDir, requireIface)
if nargin < 1 || isempty(repoRoot)
    here = fileparts(mfilename('fullpath'));
    repoRoot = fileparts(fileparts(fileparts(fileparts(here))));
end
if nargin < 2 || isempty(ifaceDir)
    ifaceDir = fullfile(repoRoot, 'dependencies', 'ur5e_interface');
end
if nargin < 3 || isempty(requireIface)
    requireIface = false;
end

paths = struct( ...
    'repoRoot', repoRoot, ...
    'intRoot',  fullfile(repoRoot, 'members', 'member_a', 'integration'), ...
    'ikRoot',   fullfile(repoRoot, 'members', 'member_b', 'ik'), ...
    'ikDeps',   fullfile(repoRoot, 'members', 'member_b', 'ik', 'deps'), ...
    'penRoot',  fullfile(repoRoot, 'members', 'member_b', 'pen_gripper'), ...
    'pushRoot', fullfile(repoRoot, 'members', 'member_b', 'push_test'), ...
    'rrRoot',   fullfile(repoRoot, 'members', 'member_c', 'rr'), ...
    'ifaceDir', ifaceDir);

addpath(paths.repoRoot, paths.intRoot, paths.ikRoot, paths.ikDeps, ...
    paths.rrRoot, paths.penRoot, paths.pushRoot, '-begin');

if exist(paths.ifaceDir, 'dir') == 7
    addpath(paths.ifaceDir, '-end');
elseif requireIface
    error('rdkdc_int:InterfaceNotFound', 'ur5_interface directory not found: %s', paths.ifaceDir);
end
end
