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
import "FileOutputStream"
import "AbFile"
import "FileNotFoundException"

public class AbFileOutputStream : FileOutputStream
{
public:
   AbFileOutputStream jinit_AbFileOutputStream_2(JString name, bool append)
   {
      {
        jinit_FileOutputStream_2(name, append);
      }
      return this;
   }
};


void AbFileOutputStream_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AbFileOutputStream AbFileOutputStream_createFromAbFile(AbFile file)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_2(file.getPath(), false);
}

AbFileOutputStream AbFileOutputStream_createFromAbFileAppend(AbFile file, bool append)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_2(file.getPath(), append);
}

AbFileOutputStream AbFileOutputStream_createFromFilePath(JString name)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_2(name, false);
}

AbFileOutputStream AbFileOutputStream_createFromFilePathAppend(JString name, bool append)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_2(name, append);
}


