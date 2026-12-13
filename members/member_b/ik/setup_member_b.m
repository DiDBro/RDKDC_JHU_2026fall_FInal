function setup_member_b()
% Add only this module and the supplied inverter dependencies.
root = fileparts(mfilename('fullpath'));
deps = fullfile(root,'deps');
addpath(root,deps,'-begin');
for name = {'ur5InvKin','DH','ROTX','ROTZ','test_ur5InvKin'}
    f = name{1};
    assert(strcmp(which(f),fullfile(deps,[f '.m'])), ...
        'rdkdc_ik:Path','Conflicting %s on MATLAB path: %s',f,which(f));
end
assert(strcmp(which('ur5FwdKin'),fullfile(root,'ur5FwdKin.m')), ...
    'rdkdc_ik:Path','Conflicting ur5FwdKin on MATLAB path.');
end
