function setup_ik()
% Add IK and course files to the path, check no conflicts
root = fileparts(mfilename('fullpath'));
deps = fullfile(fileparts(root),'course_files');
addpath(root,deps,'-begin');
for name = {'ur5InvKin','DH','ROTX','ROTZ','test_ur5InvKin'}
    f = name{1};
    assert(strcmp(which(f),fullfile(deps,[f '.m'])), ...
        'rdkdc_ik:Path','Conflicting %s on MATLAB path: %s',f,which(f));
end
assert(strcmp(which('ur5FwdKin'),fullfile(root,'ur5FwdKin.m')), ...
    'rdkdc_ik:Path','Conflicting ur5FwdKin on MATLAB path.');
end
