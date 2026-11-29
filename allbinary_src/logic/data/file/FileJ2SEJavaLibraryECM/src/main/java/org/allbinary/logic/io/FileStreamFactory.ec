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
import "AbPath"
import "AbFile"
import "AbFileInputStream"
import "AbFileOutputStream"

public class FileStreamFactory : JObject
{
public:
   FileStreamFactory jinit_FileStreamFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual AbFileInputStream getFileInputStreamInstance(JString path, JString fileName)
   {
        AbPath FILEABPATH;
        AbFile file;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(path, fileName);
        file = AbFile_createAbFileFromAbPath(FILEABPATH);
        return AbFileInputStream_createFromAbFile(file);
   }
   virtual AbFileOutputStream getFileOutputStreamInstance(JString path, JString fileName)
   {
        AbPath FILEABPATH;
        AbFile file;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(path, fileName);
        file = AbFile_createAbFileFromAbPath(FILEABPATH);
        if (file.exists()) {
            file.delete_();
            file.createNewFile();
        }
        return AbFileOutputStream_createFromAbFile(file);
   }
   virtual void delete_(JString path, JString fileName)
   {
        AbPath FILEABPATH;
        AbFile file;
        FILEABPATH = (AbPath { }).jinit_AbPath_2(path, fileName);
        file = AbFile_createAbFileFromAbPath(FILEABPATH);
        file.delete_();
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
        jtemp2 = NullUtil_getInstance();
        if ((FileStreamFactory_jclinit(), FileStreamFactory_SINGLETON) == jtemp2.NULL_OBJECT) {
            FileStreamFactory_SINGLETON = (FileStreamFactory { }).jinit_FileStreamFactory_0();
        }
        return ((FileStreamFactory)((FileStreamFactory_jclinit(), FileStreamFactory_SINGLETON)));
}


