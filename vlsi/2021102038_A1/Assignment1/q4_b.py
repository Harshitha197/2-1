import os
for i in range(1,501):
    fp1 = open("q4_netlist.ckt",'r')
    fp2 =open("temp1.ckt",'w')
    data = fp1.read()
    str1=".option temp = 27C"
    w = ((80*i)/float(500))
    str2=".option temp = "+str(w)+"C"
    data = data.replace(str1,str2)
   # print(data)
    fp2.write(data)
    fp1.close()
    fp2.close()
    os.system("ngspice temp1.ckt")
