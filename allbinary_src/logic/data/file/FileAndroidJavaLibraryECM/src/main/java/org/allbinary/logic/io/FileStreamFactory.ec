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
import "NullUtil"
import "ResourceUtil"
import "Context"
import "AbFileInputStream"
import "AbFileOutputStream"

public class FileStreamFactory : JObject
{
public:
   JObject context;
   FileStreamFactory jinit_FileStreamFactory_1(Context context)
   {
      jinit_JObject_0();
      {
        this.context = context;
      }
      return this;
   }
   virtual AbFileInputStream getFileInputStreamInstance(JString path, JString fileName)
   {
      Context jtemp4;
        jtemp4 = this.getContext();
        return (AbFileInputStream { }).jinit_AbFileInputStream_1_FileInputStream(jtemp4.openFileInput(fileName));
   }
   virtual AbFileOutputStream getFileOutputStreamInstance(JString path, JString fileName)
   {
        Context context;
        context = this.getContext();
        context.deleteFile(fileName);
        return (AbFileOutputStream { }).jinit_AbFileOutputStream_1(context.openFileOutput(fileName, 0));
   }
   virtual void delete_(JString path, JString fileName)
   {
      Context jtemp5;
        jtemp5 = this.getContext();
        jtemp5.deleteFile(fileName);
   }
   Context getContext()
   {
        return ((Context)(this.context));
   }
};

JObject FileStreamFactory_SINGLETON;

void FileStreamFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   FileStreamFactory_SINGLETON = jtemp1.NULL_OBJECT;
}

FileStreamFactory FileStreamFactory_getInstance()
{
      NullUtil jtemp2;
      ResourceUtil jtemp3;
        jtemp2 = NullUtil_getInstance();
        if ((FileStreamFactory_jclinit(), FileStreamFactory_SINGLETON) == jtemp2.NULL_OBJECT) {
            jtemp3 = ResourceUtil_getInstance();
            FileStreamFactory_SINGLETON = (FileStreamFactory { }).jinit_FileStreamFactory_1(jtemp3.getContext());
        }
        return ((FileStreamFactory)((FileStreamFactory_jclinit(), FileStreamFactory_SINGLETON)));
}


