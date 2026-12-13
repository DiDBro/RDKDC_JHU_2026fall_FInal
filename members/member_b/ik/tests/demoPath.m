function [targets,labels] = demoPath(start,width,travel,lift,spacing)
% Synthetic push, rise, cross, descend, push back, rise and return.
% Local test fixture only. A owns taught pose, real route and contact model.
rdkdc_ik.pose(start);
validateattributes([width travel lift spacing],{'double'},{'positive','finite','real'});
offsets = [0 0;travel 0;travel lift;travel+width lift;...
    travel+width 0;width 0;width lift;0 lift;0 0];
targets = start; labels = 0;
for k=1:size(offsets,1)-1
    delta = offsets(k+1,:)-offsets(k,:);
    n = ceil(norm(delta)/spacing);
    for j=1:n
        p = offsets(k,:)+(j/n)*delta;
        T = start; T([1 3],4) = start([1 3],4)+p';
        targets(:,:,end+1) = T; labels(end+1) = k; %#ok<AGROW>
    end
end
end
