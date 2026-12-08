dat=readlines("inp1.txt")
datnum = str2double(dat);
%% 
% Part 1

edg = (min(datnum)-0.5):(max(datnum)+0.5);
histogram(datnum,edg)
[cnt, cats] = histcounts(datnum,edg)
[~, inx] = sort(cnt,'descend')
top3 = ceil(cats(inx(1:3)))
prod(top3)
%% 
% Part 2

[scnt, inx] = sort(cnt)
inx(scnt==0)=[]
low3 = ceil(cats(inx(1:3)))
prod(low3)