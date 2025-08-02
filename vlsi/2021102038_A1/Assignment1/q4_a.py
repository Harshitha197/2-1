import os
for i in range(1,11):
    fp1 = open("q4_a.ckt",'r')
    fp2 =open("temp1.ckt",'w')
    data = fp1.read()
    str1=".param W_N1 =  22n"
    w = i*22
    str2=".param W_N1 = "+str(22*i)+"n"
    data = data.replace(str1,str2)
    # print(data)
    fp2.write(data)
    fp1.close()
    fp2.close()
    os.system("ngspice temp1.ckt")

#varying width of N2
"""
for i in range(1,11):
    fp1 = open("q4_Netlist.ckt",'r')
    fp2 =open("temp1.ckt",'w')
    data = fp1.read()
    str1=".param W_N2 =  22n"
    w = i*22
    str2=".param W_N2 = "+str(22*i)+"n"
    data = data.replace(str1,str2)
    # print(data)
    fp2.write(data)
    fp1.close()
    fp2.close()
    os.system("ngspice temp1.ckt")
"""

#Varying width of P1
"""
for i in range(1,11):
    fp1 = open("q4_Netlist.ckt",'r')
    fp2 =open("temp1.ckt",'w')
    data = fp1.read()
    str1=".param W_P1 =  22n"
    w = i*22
    str2=".param W_P1 = "+str(22*i)+"n"
    data = data.replace(str1,str2)
    # print(data)
    fp2.write(data)
    fp1.close()
    fp2.close()
    os.system("ngspice temp1.ckt")
"""

#varying width of P2
"""
for i in range(1,11):
    fp1 = open("q4_Netlist.ckt",'r')
    fp2 =open("temp1.ckt",'w')
    data = fp1.read()
    str1=".param W_P2 =  22n"
    w = i*22
    str2=".param W_P2 = "+str(22*i)+"n"
    data = data.replace(str1,str2)
    # print(data)
    fp2.write(data)
    fp1.close()
    fp2.close()
    os.system("ngspice temp1.ckt")
"""