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
import "OutputStream"
import "FileOutputStream"
import "AbFileNativeUtil"
import "AbFile"
import "FileNotFoundException"
import "IOException"
import "FileChannel"

public class AbFileOutputStream : OutputStream
{
public:
   FileOutputStream fileOutputStream;
   AbFileOutputStream jinit_AbFileOutputStream_1(FileOutputStream fileOutputStream)
   {
      jinit_OutputStream_0();
      {
        this.fileOutputStream = fileOutputStream;
      }
      return this;
   }
   virtual void close()
   {
        this.fileOutputStream.close();
   }
   virtual FileChannel getChannel()
   {
        return this.fileOutputStream.getChannel();
   }
   virtual void write_1_byteA(char * buffer)
   {
        this.fileOutputStream.write((void *)(buffer));
   }
   virtual void write_3(char * buffer, int offset, int count)
   {
        this.fileOutputStream.write((void *)(buffer), offset, count);
   }
   virtual void write_1(int b)
   {
        this.fileOutputStream.write(b);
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
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_1((FileOutputStream { }).jinit_FileOutputStream_1(AbFileNativeUtil_get_(file)));
}

AbFileOutputStream AbFileOutputStream_createFromAbFileAppend(AbFile file, bool append)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_1((FileOutputStream { }).jinit_FileOutputStream_1(file.getPath()));
}

AbFileOutputStream AbFileOutputStream_createFromFilePath(JString name)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_1((FileOutputStream { }).jinit_FileOutputStream_1(name));
}

AbFileOutputStream AbFileOutputStream_createFromFilePathAppend(JString name, bool append)
{
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_1((FileOutputStream { }).jinit_FileOutputStream_1(name));
}


