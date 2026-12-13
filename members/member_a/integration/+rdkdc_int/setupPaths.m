function paths = setupPaths(repoRoot, ifaceDir, requireIface)
%SETUPPATHS Deterministic MATLAB path setup for integrated UR5 push-and-place.
%   paths = rdkdc_int.setupPaths()
%   paths = rdkdc_int.setupPaths(repoRoot, ifaceDir, requireIface)
%
% Avoids addpath(genpath(...)) to prevent duplicate-helper shadowing (ISS-009).
% Loads only the canonical UR5 integration, Member B IK (+ deps), Pen Gripper,
% Push Test, Member C UR5 RR, and (when online) rdkdc ur5_interface folders.
%
% Provenance: Member A (Di Xiao, Project Lead); AI-generated under DEC-009
% (session MA-20261213T224411+0800-7a3e91c4).

if nargin < 1 || isempty(repoRoot)
    here = fileparts(mfilename('fullpath')); % .../+rdkdc_int
    repoRoot = fileparts(fileparts(fileparts(fileparts(here))));
end
if nargin < 2 || isempty(ifaceDir)
    ifaceDir = fullfile(getenv('HOME'), 'rdkdc_ws', 'src', 'rdkdc', 'ur5e_interface');
end
if nargin < 3 || isempty(requireIface)
    requireIface = false;
end

paths = struct();
paths.repoRoot = repoRoot;
paths.intRoot  = fullfile(repoRoot, 'members', 'member_a', 'integration');
paths.ikRoot   = fullfile(repoRoot, 'members', 'member_b', 'ik');
paths.ikDeps   = fullfile(paths.ikRoot, 'deps');
paths.penRoot  = fullfile(repoRoot, 'members', 'member_b', 'pen_gripper');
paths.pushRoot = fullfile(repoRoot, 'members', 'member_b', 'push_test');
paths.rrRoot   = fullfile(repoRoot, 'members', 'member_c', 'rr');
paths.ifaceDir = ifaceDir;

assert(exist(fullfile(paths.intRoot, '+rdkdc_int'), 'dir') == 7, ...
    'rdkdc_int:Paths', 'Integration package not found at %s', paths.intRoot);
assert(exist(fullfile(paths.ikRoot, '+rdkdc_ik'), 'dir') == 7, ...
    'rdkdc_int:Paths', 'Member B IK package not found at %s', paths.ikRoot);
assert(exist(fullfile(paths.rrRoot, '+rdkdc_rr'), 'dir') == 7, ...
    'rdkdc_int:Paths', 'Member C RR package not found at %s', paths.rrRoot);

% Add canonical directories explicitly (no genpath).
addpath(paths.repoRoot, paths.intRoot, paths.rrRoot, paths.penRoot, paths.pushRoot, '-begin');

% Delegate Member B path hygiene assertions (ur5InvKin, DH, ROTX, ROTZ, ur5FwdKin).
oldDir = pwd;
cleaner = onCleanup(@() cd(oldDir));
cd(paths.ikRoot);
setup_member_b();
clear cleaner;

if exist(paths.ifaceDir, 'dir') == 7
    addpath(paths.ifaceDir, '-end');
elseif requireIface
    error('rdkdc_int:InterfaceNotFound', ...
        'rdkdc ur5_interface directory not found at %s (pass opt.ifaceDir).', paths.ifaceDir);
end
end
