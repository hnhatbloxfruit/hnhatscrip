local LL0jIO1Iijo=(getfenv and getfenv(1)) or _ENV or _G
local IIjOoll,IiLIiioo1L=string.byte,string.char
local function j01ijL(lOlIojLLO1,L0ILOO0loii1i1)
local lLO0O1I=""
local ioo110ILlijI1=#L0ILOO0loii1i1
for ji11joOj=1,#lOlIojLLO1 do lLO0O1I=lLO0O1I..IiLIiioo1L((IIjOoll(lOlIojLLO1,ji11joOj)-IIjOoll(L0ILOO0loii1i1,(ji11joOj-1)%ioo110ILlijI1+1))%256) end
return lLO0O1I
end
local jIOLoo00=LL0jIO1Iijo[j01ijL("\000R!\205m\027","\141\237\181h\n\167b")]
local LLL0Ilj1loi1o=LL0jIO1Iijo[j01ijL("\211\247:\138\206\234","`\131\200!")][j01ijL("\234`\173","w\235Ktj")]
local iLIIO11jlO=LL0jIO1Iijo[j01ijL("\238:t\226\236","z\217\018v\135\141\159")][j01ijL("Q\255ya\002\132","\238\144\011\254\161\016D")]
local io00ilOlLiIoOl=LL0jIO1Iijo[j01ijL("up\181\002","\008\015A\154\137")][j01ijL("\156\153\159MX","6-0\222\230\234\157")]
local l10ijOO=LL0jIO1Iijo[j01ijL("]K\245^I\233NN","\233\220\135")]
local l01oOi0=LL0jIO1Iijo[j01ijL("\224\000\153\153\237","{\142'*")]
local Ij0j0O0oIL=LL0jIO1Iijo[j01ijL("\171]:\156","7\228\202")]
local LoiILji1Ij=LL0jIO1Iijo[j01ijL("\2502\147/0*\244A\128$7\027","\147\205\031\194\203\182")]
local jjoI00IIjLjI=LL0jIO1Iijo[j01ijL("\229bn\218fk","s\001\247")]
local lloIOlL=LL0jIO1Iijo[j01ijL("\238\169\174\232","\128D6t\223\145\030")]
local lij1Iijio1I,iiLLIL,lOi0o0I1L0IL1,Iili1Lioiol1O=j01ijL("\002\181\175\250\185","\142TM"),j01ijL("\246\165\138\170+\153P\254","\1440\028G\1830\225"),j01ijL("\143\191.\026\222\162","0`\197\166y"),j01ijL(">\218hH\198X","\223{\005\231Z\236c")
local Lj1IjIi=(IiLIiioo1L(67,78)=="CN" and 6782 or 91)+IIjOoll("T")+l10ijOO("8346")*3+jIOLoo00("#",0,0)*24
local l0ooL1Lio1Oi=LL0jIO1Iijo[j01ijL(". \003#\225","\186\191\161\183|au")][j01ijL("\027\016\017\022","\171\175\174")] or function(...) return {n=jIOLoo00("#",...),...} end
local jO01Oii10LL=LL0jIO1Iijo[j01ijL("\156\186\174\148\190","(YL")][j01ijL("\247\1360\227}+","\130\026\192")] or LL0jIO1Iijo[j01ijL("9WMH'T","\196\233\221\231")]
local ii0LIi00Il="giTLjD9eyh1JPCAnYs+8vaXq2Kw0pxZ7kfucFl5ISMrE4dUz/NVWbot6OHGmQBR3"
local function IjL0ILliI1ijIo(I11ojI00)
local j11l10={}
for ioL0iojLILLO=1,64 do j11l10[IIjOoll(ii0LIi00Il,ioL0iojLILLO)]=ioL0iojLILLO-1 end
local ii1Ii1lOl1iI,ilLljILLl,lojOL1i,l1lOLjj={},0,0,0
for ioL0iojLILLO=1,#I11ojI00 do
local llOlLOIOoIOiIo=j11l10[IIjOoll(I11ojI00,ioL0iojLILLO)]
if llOlLOIOoIOiIo then
ilLljILLl=ilLljILLl*64+llOlLOIOoIOiIo
lojOL1i=lojOL1i+6
if lojOL1i>=8 then lojOL1i=lojOL1i-8 l1lOLjj=l1lOLjj+1 ii1Ii1lOl1iI[l1lOLjj]=IiLIiioo1L(io00ilOlLiIoOl(ilLljILLl/(2^lojOL1i))%256) ilLljILLl=ilLljILLl%(2^lojOL1i) end
end
end
return iLIIO11jlO(ii1Ii1lOl1iI)
end
local Ioo0OIOjoiOjj="aDDVhosw2X7WV/4HdxTEcBdcJC9FSQf8qLaAUrDOxmxiVzVfCTBS1B++HhLuMahMCf2m8FTvBV0Q5xZkHfDgjgac3qCRUv3t4ar5n74EGZOs4ADDGszU/eMFURaSCXHFV7n+ETpk3qSdiFfYqsEwzPlxsxCCZ41219OvRZytSRsMMkaOFJ8kz9tKKGPQWv9Lzu+g5+GSsPf3oSNr2h8tuGMITgFifw1IFF3UHQQuE26gYAjjeOZSZWcZx2kiD29Ybk5vIwIlTiWi79DTt40eTTVD4m+Yz5dJnP0jUUp37wGJUtM1JdHFLryrbuYqEqZwldAw4epGJ21tHFpw8jbO5JzL5RM1npp8TFX9jkan4iMsCdtFxKpv0MLhBvzNOTKwHP0yh9LDkJ0XssKGZ9/n1DxC+j409AX/D93qWYL8nrNxp3ctle55W89I0Z9skmKC18cvpcBwiP78EDs6L/r5+8HL0+LCp9uCqQdlk87HfGGwhamvP72rmY5Qi7/4/DsRtJRYZwMILIEJQBKsQibAkPU+oK1G28qjZk3uZ69MTDV74zu4aPdjOp+HB2Xo5ByyKYQ+DPQgIhkmtX14tACScAckHIMe7rYvR+TdyJ1HTgg21sGUt+WNgsaH/u4dtkuBHXUY+KYYgs6pbCrVUUOdQ8/9OLCpR4RW0orJmlqHwWOzwA9yiUBqD6SoIA13Zo+ud6SDfTakLxTrBcaPVNqCw2e5uKcPSq4xbgj+yDlSE7KYsLOfZkm/Hohdkhn+TMKdNCvV5es2Vu84ip/5ZoX1tnzBbhCH+D3uHpglrHypKVgbfvw5oN3u1uMFRtxCgmbKGv8sCZKHkmwCBoIFBUODgx0/PtV82Qsm4PKd0EIV6CO2UW9OSZ6WEAtxEO0B/L7Us4pQkwcUvYrJZllmIkJlCGOOFi2+g9fK6s9slgWTIckfDZpeKe0z1/1x6glAq5dUH7rD1xe7P1LuPZXAkNKu0LjvPxjcioDlXzpaI9hxSF6jiXCOk6+Ag0haQu6FmgLki2ZAIl9hqTBy4bMqIJNItKxvZ4Q+QNyJ2F973c61FpksfoHv+FuEhY=="
local IIi0liO0L=IjL0ILliI1ijIo(Ioo0OIOjoiOjj)
Ioo0OIOjoiOjj=nil
if #IIi0liO0L~=808 then l01oOi0("VM integrity check failed",0) end
local function loILIj0OO()
local iLIO0Oo=(160020680)+Lj1IjIi
local iljI0jI=9
local LjL0iIIjl1IO=0
return function()
LjL0iIIjl1IO=LjL0iIIjl1IO+1
iLIO0Oo=(iLIO0Oo*54777+1740159651)%4294967296
local iLjl1i=IIjOoll(IIi0liO0L,LjL0iIIjl1IO)
local lOIjo0I1Ijo=(io00ilOlLiIoOl(iLIO0Oo/65536)+iljI0jI+(LjL0iIIjl1IO-1)*200)%256
local jLi0liioIioOI=(iLjl1i-lOIjo0I1Ijo)%256
iljI0jI=(iljI0jI*53+iLjl1i+1)%251
return jLi0liioIioOI
end
end
local ijolIo=loILIj0OO()
local lOil0O10L0,jl0O1o=1,0
for jI1Oo1L1j1L=1,#IIi0liO0L do
local jLi0liioIioOI=ijolIo()
lOil0O10L0=(lOil0O10L0*257+jLi0liioIioOI+1)%4294967291
jl0O1o=(jl0O1o*65599+jLi0liioIioOI+1)%4294967279
end
if lOil0O10L0~=2253447198 or jl0O1o~=1064717933 then l01oOi0("VM integrity check failed",0) end
ijolIo=loILIj0OO()
local LjL0iIIjl1IO=1
local function LoI1jIOl(jI1Oo1L1j1L)
if jI1Oo1L1j1L<0 or LjL0iIIjl1IO+jI1Oo1L1j1L-1>#IIi0liO0L then l01oOi0("VM payload is truncated",0) end
end
local function jjoLI1LOij()
LoI1jIOl(1)
local jI1Oo1L1j1L=ijolIo()
LjL0iIIjl1IO=LjL0iIIjl1IO+1
return jI1Oo1L1j1L
end
local function iLolo0jL()
LoI1jIOl(2)
local jI1Oo1L1j1L=ijolIo()
local jLi0liioIioOI=ijolIo()
LjL0iIIjl1IO=LjL0iIIjl1IO+2
return jI1Oo1L1j1L+jLi0liioIioOI*256
end
local function ljI1jLioiiI1ol()
LoI1jIOl(4)
local jI1Oo1L1j1L=ijolIo()
local jLi0liioIioOI=ijolIo()
local iLjl1i=ijolIo()
local jiOIOoo1io=ijolIo()
LjL0iIIjl1IO=LjL0iIIjl1IO+4
return jI1Oo1L1j1L+jLi0liioIioOI*256+iLjl1i*65536+jiOIOoo1io*16777216
end
local function iooIj1()
local jI1Oo1L1j1L=ljI1jLioiiI1ol()
LoI1jIOl(jI1Oo1L1j1L)
local jLi0liioIioOI={}
for iLjl1i=1,jI1Oo1L1j1L do jLi0liioIioOI[iLjl1i]=IiLIiioo1L(ijolIo()) end
LjL0iIIjl1IO=LjL0iIIjl1IO+jI1Oo1L1j1L
return iLIIO11jlO(jLi0liioIioOI)
end
local function ljLojL0L1iO()
local jI1Oo1L1j1L=jjoLI1LOij()
local jLi0liioIioOI=iooIj1()
if jI1Oo1L1j1L==0 then return l10ijOO(jLi0liioIioOI)
elseif jI1Oo1L1j1L==1 then return jLi0liioIioOI
elseif jI1Oo1L1j1L==2 then return 1/0
elseif jI1Oo1L1j1L==3 then return -1/0
else return 0/0 end
end
local function LlOjioOi()
local l1olioOjl={}
return function(II0LIjO0iOl1jj,LII101O0IoLoIj)
if LII101O0IoLoIj~=nil then
l1olioOjl[II0LIjO0iOl1jj]=(LII101O0IoLoIj+(II0LIjO0iOl1jj[8]%65536)*26572+(Lj1IjIi%65536))%65536
else
return (l1olioOjl[II0LIjO0iOl1jj]-(II0LIjO0iOl1jj[8]%65536)*26572-(Lj1IjIi%65536))%65536
end
end
end
local liIOioI0joj0LL=LlOjioOi()
local function jjili1o(LoILLl)
if LoILLl>200 then l01oOi0("VM function nesting limit exceeded",0) end
local L100L11LOjo0O1=jjoLI1LOij()
local jI1Oo1L1j1L=jjoLI1LOij()
if jI1Oo1L1j1L>1 then l01oOi0("VM invalid function flags",0) end
local jI1LjjiliO=ljI1jLioiiI1ol()
local IoIIiLiLjiio0=jI1LjjiliO%65536
local jLi0liioIioOI=iLolo0jL()
local jOjo0lo={}
for iLjl1i=1,jLi0liioIioOI do local LOollLO0=iLolo0jL() jOjo0lo[iLjl1i]={LOollLO0,iooIj1()} end
local jiOIOoo1io=ljI1jLioiiI1ol()
LoI1jIOl(jiOIOoo1io*12)
local j1oiiO0j1jL1iL={}
for iLjl1i=1,jiOIOoo1io do
j1oiiO0j1jL1iL[iLjl1i]={iLolo0jL(),ljI1jLioiiI1ol(),ljI1jLioiiI1ol(),iLolo0jL()}
for jjO1I0l0=1,4 do IoIIiLiLjiio0=(IoIIiLiLjiio0*131+j1oiiO0j1jL1iL[iLjl1i][jjO1I0l0]%65536+jjO1I0l0)%65536 end
end
local LjL0iIIjl1IO=iLolo0jL()
local LLoojoj={}
for iLjl1i=1,LjL0iIIjl1IO do LLoojoj[iLjl1i]=jjili1o(LoILLl+1) end
local II001OLoL1i0L=iLolo0jL()
local ljILIOOO={}
for iLjl1i=1,II001OLoL1i0L do ljILIOOO[iLjl1i]={jjoLI1LOij(),iLolo0jL()} end
local II0LIjO0iOl1jj={L100L11LOjo0O1,jI1Oo1L1j1L,j1oiiO0j1jL1iL,jOjo0lo,LLoojoj,ljILIOOO,{},jI1LjjiliO}
liIOioI0joj0LL(II0LIjO0iOl1jj,(Lj1IjIi+54990+IoIIiLiLjiio0)%65536)
return II0LIjO0iOl1jj
end
local function Ililoij1(I0LLIiiIOI,li0ilLjioo,LOollLO0,LII101O0IoLoIj)
if li0ilLjioo[LOollLO0]~=nil then return li0ilLjioo[LOollLO0] end
local I11ojI00=I0LLIiiIOI[LOollLO0]
local j11l10=I11ojI00[1]
local ioL0iojLILLO=I11ojI00[2]
local ii1Ii1lOl1iI=(LII101O0IoLoIj+j11l10*251+1)%65536
local ilLljILLl={}
for lojOL1i=1,#ioL0iojLILLO do
ii1Ii1lOl1iI=(ii1Ii1lOl1iI*40503+12345)%65536
ilLljILLl[lojOL1i]=IiLIiioo1L((IIjOoll(ioL0iojLILLO,lojOL1i)-io00ilOlLiIoOl(ii1Ii1lOl1iI/256)%256-lojOL1i*(LII101O0IoLoIj%256))%256)
end
local l1lOLjj=iLIIO11jlO(ilLljILLl)
if #l1lOLjj<5 then l01oOi0("VM invalid constant",0) end
local llOlLOIOoIOiIo=IIjOoll(l1lOLjj,1)
local i01oOjI00=IIjOoll(l1lOLjj,2)+IIjOoll(l1lOLjj,3)*256+IIjOoll(l1lOLjj,4)*65536+IIjOoll(l1lOLjj,5)*16777216
if i01oOjI00~=#l1lOLjj-5 or llOlLOIOoIOiIo>4 then l01oOi0("VM invalid constant",0) end
local iIlL0L0j=LLL0Ilj1loi1o(l1lOLjj,6,5+i01oOjI00)
local I1I1LiL0OIIO
if llOlLOIOoIOiIo==0 then I1I1LiL0OIIO=l10ijOO(iIlL0L0j) elseif llOlLOIOoIOiIo==1 then I1I1LiL0OIIO=iIlL0L0j elseif llOlLOIOoIOiIo==2 then I1I1LiL0OIIO=1/0 elseif llOlLOIOoIOiIo==3 then I1I1LiL0OIIO=-1/0 else I1I1LiL0OIIO=0/0 end
li0ilLjioo[LOollLO0]=I1I1LiL0OIIO
return I1I1LiL0OIIO
end
local ljl110={}
local lLjjli=iLolo0jL()
for jLllIOO=1,lLjjli do local jI1Oo1L1j1L=iLolo0jL() local jLi0liioIioOI=iLolo0jL() ljl110[jI1Oo1L1j1L]=jLi0liioIioOI end
local LiIj0IoiiIi0i=jjili1o(0)
if LjL0iIIjl1IO~=#IIi0liO0L+1 then l01oOi0("VM trailing payload data",0) end
IIi0liO0L=nil
ijolIo=nil
local LOjIoLIOL
local function jOjIOl0jLo(LiIj0IoiiIi0i,ljILIOOO)
return function(...) return LOjIoLIOL(LiIj0IoiiIi0i,ljILIOOO,l0ooL1Lio1Oi(...)) end
end
LOjIoLIOL=function(LiIj0IoiiIi0i,ljILIOOO,Il01iL11o)
local ll1j11O1lLj0={}
local LL101jiloO=0
local L100L11LOjo0O1=LiIj0IoiiIi0i[1]
local LjjIjlOl10=Il01iL11o.n
for jI1Oo1L1j1L=1,L100L11LOjo0O1 do ll1j11O1lLj0[jI1Oo1L1j1L-1]=Il01iL11o[jI1Oo1L1j1L] end
local Ijl1Io0l11,iIiIILiljliL={},0
if LiIj0IoiiIi0i[2]==1 then iIiIILiljliL=LjjIjlOl10-L100L11LOjo0O1; if iIiIILiljliL<0 then iIiIILiljliL=0 end; for jI1Oo1L1j1L=1,iIiIILiljliL do Ijl1Io0l11[jI1Oo1L1j1L]=Il01iL11o[L100L11LOjo0O1+jI1Oo1L1j1L] end end
local j1oiiO0j1jL1iL,jOjo0lo,LLoojoj=LiIj0IoiiIi0i[3],LiIj0IoiiIi0i[4],LiIj0IoiiIi0i[5]
local iiO1i100=LiIj0IoiiIi0i[7]
local jjliLOojj00ij1=1
local II001OLoL1i0L=0
while true do
local Lo001joLiiOIl=j1oiiO0j1jL1iL[jjliLOojj00ij1]
if Lo001joLiiOIl==nil then l01oOi0("VM invalid instruction address",0) end
local iio0jL1jl1lI=(LiIj0IoiiIi0i[8]+jjliLOojj00ij1*65599)%4294967296
jjliLOojj00ij1=jjliLOojj00ij1+1
iio0jL1jl1lI=(iio0jL1jl1lI*1664525+1013904223)%4294967296
local IILLli=(Lo001joLiiOIl[1]-iio0jL1jl1lI)%65536
iio0jL1jl1lI=(iio0jL1jl1lI*1664525+1013904223)%4294967296
local jI1Oo1L1j1L=(Lo001joLiiOIl[4]-iio0jL1jl1lI)%65536
iio0jL1jl1lI=(iio0jL1jl1lI*1664525+1013904223)%4294967296
local jLi0liioIioOI=(Lo001joLiiOIl[3]-iio0jL1jl1lI)%4294967296
iio0jL1jl1lI=(iio0jL1jl1lI*1664525+1013904223)%4294967296
local iLjl1i=(Lo001joLiiOIl[2]-iio0jL1jl1lI)%4294967296
local jiOIOoo1io=ljl110[IILLli]
if (jjliLOojj00ij1*jjliLOojj00ij1+jjliLOojj00ij1)%2~=0 then LL101jiloO=LL101jiloO+1 end
if (jiOIOoo1io*jiOIOoo1io)%4==2 then LL101jiloO=LL101jiloO+6 end
if (jjliLOojj00ij1*jjliLOojj00ij1*jjliLOojj00ij1-jjliLOojj00ij1)%6~=0 then LL101jiloO=LL101jiloO+9 end
if (jiOIOoo1io*jiOIOoo1io+jiOIOoo1io)%2==1 then LL101jiloO=LL101jiloO-4 end
if jiOIOoo1io==33 then
local I11ojI00=Ililoij1(jOjo0lo,iiO1i100,jLi0liioIioOI+1,liIOioI0joj0LL(LiIj0IoiiIi0i));ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00
elseif jiOIOoo1io==25 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=(I11ojI00<j11l10)
elseif jiOIOoo1io==19 then
local ioL0iojLILLO
if jLi0liioIioOI==0 then ioL0iojLILLO=II001OLoL1i0L-jI1Oo1L1j1L-1 else ioL0iojLILLO=jLi0liioIioOI end
local j11l10=ll1j11O1lLj0[jI1Oo1L1j1L]
for I11ojI00=1,ioL0iojLILLO do j11l10[iLjl1i+I11ojI00]=ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00] end
elseif jiOIOoo1io==29 then
ll1j11O1lLj0[jI1Oo1L1j1L]={}
elseif jiOIOoo1io==34 then
for I11ojI00=jI1Oo1L1j1L,jI1Oo1L1j1L+jLi0liioIioOI do ll1j11O1lLj0[I11ojI00]=nil end
elseif jiOIOoo1io==43 then
LL101jiloO=(LL101jiloO+jLi0liioIioOI)%(iLjl1i+1)
elseif jiOIOoo1io==30 then
ll1j11O1lLj0[jI1Oo1L1j1L]={ll1j11O1lLj0[jLi0liioIioOI]}
elseif jiOIOoo1io==8 then
ll1j11O1lLj0[jI1Oo1L1j1L]=(jLi0liioIioOI~=0)
elseif jiOIOoo1io==12 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI]+ll1j11O1lLj0[iLjl1i]
elseif jiOIOoo1io==4 then
local I11ojI00=ll1j11O1lLj0[jI1Oo1L1j1L]
if Ij0j0O0oIL(I11ojI00)~=iiLLIL then
local j11l10=LoiILji1Ij(I11ojI00)
if j11l10~=nil and Ij0j0O0oIL(j11l10)~=lij1Iijio1I then l01oOi0("Protected iterator metatables require an explicit iterator function",0) end
local ioL0iojLILLO=j11l10 and jjoI00IIjLjI(j11l10,lOi0o0I1L0IL1)
if ioL0iojLILLO~=nil then
ll1j11O1lLj0[jI1Oo1L1j1L],ll1j11O1lLj0[jI1Oo1L1j1L+1],ll1j11O1lLj0[jI1Oo1L1j1L+2]=ioL0iojLILLO(I11ojI00)
elseif Ij0j0O0oIL(I11ojI00)==lij1Iijio1I and (j11l10==nil or jjoI00IIjLjI(j11l10,Iili1Lioiol1O)==nil) then
ll1j11O1lLj0[jI1Oo1L1j1L],ll1j11O1lLj0[jI1Oo1L1j1L+1],ll1j11O1lLj0[jI1Oo1L1j1L+2]=lloIOlL,I11ojI00,nil
end
end
elseif jiOIOoo1io==7 then
local j11l10=LLoojoj[jLi0liioIioOI+1]
local ii1Ii1lOl1iI={}
local ilLljILLl=j11l10[6]
for I11ojI00=1,#ilLljILLl do
local lojOL1i=ilLljILLl[I11ojI00]
if lojOL1i[1]==1 then ii1Ii1lOl1iI[I11ojI00]=ll1j11O1lLj0[lojOL1i[2]] else ii1Ii1lOl1iI[I11ojI00]=ljILIOOO[lojOL1i[2]+1] end
end
ll1j11O1lLj0[jI1Oo1L1j1L]=jOjIOl0jLo(j11l10,ii1Ii1lOl1iI)
elseif jiOIOoo1io==38 then
if jLi0liioIioOI==0 then
for I11ojI00=1,iIiIILiljliL do ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00-1]=Ijl1Io0l11[I11ojI00] end
II001OLoL1i0L=jI1Oo1L1j1L+iIiIILiljliL
else
for I11ojI00=1,jLi0liioIioOI-1 do ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00-1]=Ijl1Io0l11[I11ojI00] end
end
elseif jiOIOoo1io==1 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00-j11l10
elseif jiOIOoo1io==35 then
ll1j11O1lLj0[jI1Oo1L1j1L]=#ll1j11O1lLj0[jLi0liioIioOI]
elseif jiOIOoo1io==39 then
if (not not ll1j11O1lLj0[jI1Oo1L1j1L])==(jLi0liioIioOI~=0) then jjliLOojj00ij1=iLjl1i+1 end
elseif jiOIOoo1io==20 then
local I11ojI00,j11l10,ioL0iojLILLO=ll1j11O1lLj0[jI1Oo1L1j1L],ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];I11ojI00[j11l10]=ioL0iojLILLO
elseif jiOIOoo1io==26 then
ll1j11O1lLj0[jI1Oo1L1j1L]=-ll1j11O1lLj0[jLi0liioIioOI]
elseif jiOIOoo1io==40 then
ll1j11O1lLj0[jI1Oo1L1j1L]=not ll1j11O1lLj0[jLi0liioIioOI]
elseif jiOIOoo1io==32 then
ljILIOOO[jLi0liioIioOI+1][1]=ll1j11O1lLj0[jI1Oo1L1j1L]
elseif jiOIOoo1io==16 then
for I11ojI00=jI1Oo1L1j1L,jI1Oo1L1j1L+2 do
ll1j11O1lLj0[I11ojI00]=l10ijOO(ll1j11O1lLj0[I11ojI00])
if ll1j11O1lLj0[I11ojI00]==nil then l01oOi0("Numeric for bounds and step must be numbers",0) end
end
local j11l10=ll1j11O1lLj0[jI1Oo1L1j1L+2]
local ioL0iojLILLO
if j11l10>0 then ioL0iojLILLO=ll1j11O1lLj0[jI1Oo1L1j1L]<=ll1j11O1lLj0[jI1Oo1L1j1L+1] else ioL0iojLILLO=ll1j11O1lLj0[jI1Oo1L1j1L]>=ll1j11O1lLj0[jI1Oo1L1j1L+1] end
if ioL0iojLILLO then ll1j11O1lLj0[jI1Oo1L1j1L+3]=ll1j11O1lLj0[jI1Oo1L1j1L] else jjliLOojj00ij1=jLi0liioIioOI+1 end
elseif jiOIOoo1io==37 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ljILIOOO[jLi0liioIioOI+1][1]
elseif jiOIOoo1io==23 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=(I11ojI00==j11l10)
elseif jiOIOoo1io==11 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00*j11l10
elseif jiOIOoo1io==41 then
ll1j11O1lLj0[jI1Oo1L1j1L]=(ll1j11O1lLj0[jLi0liioIioOI]<=ll1j11O1lLj0[iLjl1i])
elseif jiOIOoo1io==27 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI][ll1j11O1lLj0[iLjl1i]]
elseif jiOIOoo1io==28 then
ll1j11O1lLj0[jI1Oo1L1j1L]=(ll1j11O1lLj0[jLi0liioIioOI]>=ll1j11O1lLj0[iLjl1i])
elseif jiOIOoo1io==42 then
ll1j11O1lLj0[jI1Oo1L1j1L]=(ll1j11O1lLj0[jLi0liioIioOI]~=ll1j11O1lLj0[iLjl1i])
elseif jiOIOoo1io==3 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI]..ll1j11O1lLj0[iLjl1i]
elseif jiOIOoo1io==5 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00%j11l10
elseif jiOIOoo1io==9 then
local ioL0iojLILLO
if jLi0liioIioOI==0 then ioL0iojLILLO=II001OLoL1i0L-jI1Oo1L1j1L else ioL0iojLILLO=jLi0liioIioOI-1 end
local ii1Ii1lOl1iI={}
for I11ojI00=1,ioL0iojLILLO do ii1Ii1lOl1iI[I11ojI00]=ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00-1] end
return jO01Oii10LL(ii1Ii1lOl1iI,1,ioL0iojLILLO)
elseif jiOIOoo1io==15 then
local j11l10=ll1j11O1lLj0[jI1Oo1L1j1L]
local l1lOLjj=ll1j11O1lLj0[jI1Oo1L1j1L+1]
local llOlLOIOoIOiIo=ll1j11O1lLj0[jI1Oo1L1j1L+2]
local ilLljILLl=l0ooL1Lio1Oi(j11l10(l1lOLjj,llOlLOIOoIOiIo))
local lojOL1i=ilLljILLl[1]
if lojOL1i~=nil then
ll1j11O1lLj0[jI1Oo1L1j1L+2]=lojOL1i
for I11ojI00=1,jLi0liioIioOI do ll1j11O1lLj0[jI1Oo1L1j1L+3+I11ojI00-1]=ilLljILLl[I11ojI00] end
jjliLOojj00ij1=iLjl1i+1
end
elseif jiOIOoo1io==14 then
ll1j11O1lLj0[jI1Oo1L1j1L+1]=ll1j11O1lLj0[jLi0liioIioOI]; ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI][ll1j11O1lLj0[iLjl1i]]
elseif jiOIOoo1io==21 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00//j11l10
elseif jiOIOoo1io==31 then
local j11l10=ll1j11O1lLj0[jI1Oo1L1j1L]
local ioL0iojLILLO
if jLi0liioIioOI==0 then ioL0iojLILLO=II001OLoL1i0L-jI1Oo1L1j1L-1 else ioL0iojLILLO=jLi0liioIioOI-1 end
local ii1Ii1lOl1iI={}
for I11ojI00=1,ioL0iojLILLO do ii1Ii1lOl1iI[I11ojI00]=ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00] end
local ilLljILLl=l0ooL1Lio1Oi(j11l10(jO01Oii10LL(ii1Ii1lOl1iI,1,ioL0iojLILLO)))
if iLjl1i==0 then
local lojOL1i=ilLljILLl.n
for I11ojI00=1,lojOL1i do ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00-1]=ilLljILLl[I11ojI00] end
II001OLoL1i0L=jI1Oo1L1j1L+lojOL1i
else
for I11ojI00=1,iLjl1i-1 do ll1j11O1lLj0[jI1Oo1L1j1L+I11ojI00-1]=ilLljILLl[I11ojI00] end
end
elseif jiOIOoo1io==44 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI]^ll1j11O1lLj0[iLjl1i]
elseif jiOIOoo1io==18 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=(I11ojI00>j11l10)
elseif jiOIOoo1io==36 then
ll1j11O1lLj0[jLi0liioIioOI][1]=ll1j11O1lLj0[jI1Oo1L1j1L]
elseif jiOIOoo1io==6 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jI1Oo1L1j1L]+ll1j11O1lLj0[jI1Oo1L1j1L+2]
local j11l10=ll1j11O1lLj0[jI1Oo1L1j1L+2]
local ioL0iojLILLO
if j11l10>0 then ioL0iojLILLO=ll1j11O1lLj0[jI1Oo1L1j1L]<=ll1j11O1lLj0[jI1Oo1L1j1L+1] else ioL0iojLILLO=ll1j11O1lLj0[jI1Oo1L1j1L]>=ll1j11O1lLj0[jI1Oo1L1j1L+1] end
if ioL0iojLILLO then ll1j11O1lLj0[jI1Oo1L1j1L+3]=ll1j11O1lLj0[jI1Oo1L1j1L]; jjliLOojj00ij1=jLi0liioIioOI+1 end
elseif jiOIOoo1io==22 then
local I11ojI00=ll1j11O1lLj0[jLi0liioIioOI];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00
elseif jiOIOoo1io==2 then
local I11ojI00,j11l10=ll1j11O1lLj0[jLi0liioIioOI],ll1j11O1lLj0[iLjl1i];ll1j11O1lLj0[jI1Oo1L1j1L]=I11ojI00/j11l10
elseif jiOIOoo1io==10 then
local I11ojI00=Ililoij1(jOjo0lo,iiO1i100,jLi0liioIioOI+1,liIOioI0joj0LL(LiIj0IoiiIi0i));ll1j11O1lLj0[jI1Oo1L1j1L]=LL0jIO1Iijo[I11ojI00]
elseif jiOIOoo1io==24 then
LL0jIO1Iijo[Ililoij1(jOjo0lo,iiO1i100,jLi0liioIioOI+1,liIOioI0joj0LL(LiIj0IoiiIi0i))]=ll1j11O1lLj0[jI1Oo1L1j1L]
elseif jiOIOoo1io==17 then
jjliLOojj00ij1=jLi0liioIioOI+1
elseif jiOIOoo1io==13 then
ll1j11O1lLj0[jI1Oo1L1j1L]=ll1j11O1lLj0[jLi0liioIioOI][1]
else l01oOi0() end
end
return LL101jiloO
end
return LOjIoLIOL(LiIj0IoiiIi0i,{},l0ooL1Lio1Oi(...))
