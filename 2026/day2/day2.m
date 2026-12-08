dat = readlines("inp2.txt")
% dat = "roygbvroygbvroygbv"
wypt = "roygbv"
%% 
% Part 1

st_idx = 1;
ed_idx = 1;
stps=0;
for prpt = char(dat)
    ed_idx = strfind(wypt,prpt);
    if st_idx==ed_idx
        stps = stps+6;
    elseif st_idx>ed_idx
        stps = stps+(ed_idx-st_idx)+6;
    else
        stps = stps+(ed_idx-st_idx);
    end
    st_idx = ed_idx;
end
stps
%% 
% Part 2

dat = char(dat);

nwdat = '';
for prwp = char("rvbgyo")
    nwdat = strcat(nwdat,dat(strfind(dat,prwp)));
end
dat = nwdat;

st_idx = 1;
ed_idx = 1;
stps=0;
for prpt = char(dat)
    ed_idx = strfind(wypt,prpt);
    if st_idx==ed_idx
        stps = stps+6;
    elseif st_idx>ed_idx
        stps = stps+(ed_idx-st_idx)+6;
    else
        stps = stps+(ed_idx-st_idx);
    end
    st_idx = ed_idx;
end
stps