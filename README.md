CH8 第八章

1. #include <stdio.h>  代表使用標準程式庫
   mac/linux 標準程式庫通常放在 /usr/local/include  或 /usr/include
   
   #include "eycrypt.h" 代表是用本地程式庫
   #include "my_header_files/eycrypt.h" 加入路徑
   gcc -I/my_header_files p352.c encrypt.o checksum.o -o p352  
   -I選項告訴編輯器可以去哪裡找到標頭檔，編輯器會先檢查路徑，然後再檢查表準程式庫位置


2. 可以把.o放在一個共享目錄，當編譯時加上完整路徑即可
    gcc -I/my_header_files p352.c
        /my_object_files/encrypt.o
        /my_object_files/checksum.o -o p352  nm

3. ar 存檔命令，會在檔案中儲存一批目標文件
    ar -rcs libhfsecurity.a encrypt.o checksum.o
    所有.a 都是libXXX.a命名，存檔是靜態函式庫(static library)，所以要以lib開頭。

4. nm libhfsecurity.a. 指令列出保存文件的名字

5. clang p352.c -L./my_lib -lhfsecurity -o p352 
        -L指定位置找到my_lib , -l會找libhfsecurity.a

6. ar -t libhfsecurity.a 列出存檔中的所有檔案

7. ar -x libhfsecurity.a encrypt.o 可以把encrypt.o提取出來

9. cc -I./includes -c hfcal.c -o hfcal.o
   cc -I./includes -c elliptical.c -o elliptical.o
   ar -rcs ./libs/libhfcal.a hfcal.o
   cc elliptical.o -L./libs -lhfcal -o elliptical