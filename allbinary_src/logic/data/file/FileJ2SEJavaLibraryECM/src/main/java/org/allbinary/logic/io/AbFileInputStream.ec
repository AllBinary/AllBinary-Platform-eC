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
import "FileInputStream"
import "FileNotFoundException"
import "AbFileNativeUtil"
import "AbFile"
import "File"

public class AbFileInputStream : FileInputStream
{
public:
   AbFileInputStream jinit_AbFileInputStream_1(JString name)
   {
      {
        jinit_FileInputStream_1(name);
      }
      return this;
   }
};


void AbFileInputStream_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AbFileInputStream AbFileInputStream_createFromAbFile(AbFile file)
{
      File jtemp1;
        jtemp1 = AbFileNativeUtil_get_(file);
        return (AbFileInputStream { }).jinit_AbFileInputStream_1(jtemp1.getPath());
}

AbFileInputStream AbFileInputStream_createFromFile(File file)
{
        return (AbFileInputStream { }).jinit_AbFileInputStream_1(file.getPath());
}


