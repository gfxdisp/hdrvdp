function S = strsplit( str, delimter )

S = {};
ind = 1;
remain = str;
while true
   [str, remain] = strtok(remain, delimter );
   if isempty(str),  break;  end
   S{ind} = str;
   ind = ind + 1;
end

end