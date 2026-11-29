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
// package org.allbinary.logic.io.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceUtil"
import "Context"
import "FileNotFoundException"
import "AbFile"

public class FileFactory : JObject
{
public:
   Context context;
   FileFactory jinit_FileFactory_1(Context context)
   {
      jinit_JObject_0();
      {
        this.context = context;
      }
      return this;
   }
   virtual bool isFile(JString path)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.context.openFileInput(path);
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(FileNotFoundException))) {
            FileNotFoundException e = (FileNotFoundException)jcaught1;
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Context getContext()
   {
        return this.context;
   }
   virtual AbFile getFile(JString filePath)
   {
        return AbFile_createAbFileFromRawPath(filePath);
   }
   virtual AbFile getInstance2(AbFile file, JString childFilePath)
   {
        return AbFile_createAbFileWithChild(file, childFilePath);
   }
};

FileFactory FileFactory_SINGLETON;

void FileFactory_jclinit()
{
   static bool jdone = false;
      ResourceUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = ResourceUtil_getInstance();
    
   FileFactory_SINGLETON = (FileFactory { }).jinit_FileFactory_1(jtemp1.getContext());
}

FileFactory FileFactory_getInstance()
{
        return (FileFactory_jclinit(), FileFactory_SINGLETON);
}


