/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"
import "BufferedWriter"
import "FileWriter"
import "AbFileNativeUtil"
import "BufferedReader"
import "FileReader"
import "AbFile"

public class BufferedIOUtil : JObject
{
public:

   BufferedIOUtil jinit_BufferedIOUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void BufferedIOUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void BufferedIOUtil_copy(AbFile backupFile, AbFile backupFileBak)
{
      StringUtil jtemp1;
        JString line;
        BufferedWriter tmpOut;
        BufferedReader tmpIn;
        jtemp1 = StringUtil_getInstance();
        line = jtemp1.EMPTY_STRING;
        tmpOut = (BufferedWriter { }).jinit_BufferedWriter_1((FileWriter { }).jinit_FileWriter_1(AbFileNativeUtil_get_(backupFileBak)));
        tmpIn = (BufferedReader { }).jinit_BufferedReader_1((FileReader { }).jinit_FileReader_1(AbFileNativeUtil_get_(backupFile)));
        while (tmpIn.ready()) {
            line = tmpIn.readLine();
            tmpOut.write_3_Stringintint(line, 0, line.length());
            tmpOut.newLine();
        }
        tmpOut.flush();
}


