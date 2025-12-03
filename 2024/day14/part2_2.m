dat=readlines("input.txt");

% position is row 1(column),2(row)
% velocity is row 3,4
roboData = zeros(6,length(dat));
for ii=1:length(dat)
    roboData(:,ii) = str2double(split(dat(ii),{' ','+','=',','}));    
end
roboData([1,4],:)=[];
%grid adjustments for matlab 1 base counting
roboData([1,2],:)=roboData([1,2],:)+1;
simSecs = 100;
ax=axes;

% %test
% roboData = [2;4;2;-3] + [1;1;0;0];
% simSecs = 5;

g_rw = 103;%tall
g_cm = 101;%wide
mapgrid = zeros(g_rw,g_cm);
for ii=roboData
    prcnt = mapgrid(ii(2),ii(1));
    mapgrid(ii(2),ii(1)) = prcnt+1;
end
%% 

% roboMvmt = zeros(g_rw,g_cm,simSecs+1);
% roboMvmt(:,:,1) = mapgrid;
for jj=6001:7000
    roboData = moveRobos(roboData,g_cm,g_rw);
    p=scatter(ax,roboData(2,:),roboData(1,:),'filled','Marker','o');
    title(num2str(jj));
    saveas(ax.Parent,['ims6\fig',num2str(jj),'.jpg'])
    % pause
end

mapgrid = zeros(g_rw,g_cm);
for ii=roboData
    prcnt = mapgrid(ii(2),ii(1));
    mapgrid(ii(2),ii(1)) = prcnt+1;
end

q_rw = [1,fix(g_rw/2),fix(g_rw/2)+2,g_rw];
q_cm = [1,fix(g_cm/2),fix(g_cm/2)+2,g_cm];
s1=sum(mapgrid(q_rw(1):q_rw(2),q_cm(1):q_cm(2)),'all');
s2=sum(mapgrid(q_rw(3):q_rw(4),q_cm(1):q_cm(2)),'all');
s3=sum(mapgrid(q_rw(1):q_rw(2),q_cm(3):q_cm(4)),'all');
s4=sum(mapgrid(q_rw(3):q_rw(4),q_cm(3):q_cm(4)),'all');

msum = s1*s2*s3*s4;
fprintf("%d",msum);

function roboData = moveRobos(roboData,g_cm,g_rw)
    for kk=1:size(roboData,2)
        pr_robo = roboData(:,kk);
        c_mv = pr_robo(1)+pr_robo(3);
        if c_mv<=0
            c_mv = g_cm+c_mv;
        elseif c_mv>g_cm
            c_mv = c_mv-g_cm;
        end
        roboData(1,kk) = c_mv;
        r_mv = pr_robo(2)+pr_robo(4);
        if r_mv<=0
            r_mv = g_rw+r_mv;
        elseif r_mv>g_rw
            r_mv = r_mv-g_rw;
        end
        roboData(2,kk) = r_mv;
    end
end

