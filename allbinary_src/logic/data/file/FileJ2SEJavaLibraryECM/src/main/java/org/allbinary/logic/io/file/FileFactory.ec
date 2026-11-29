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
import "AbFile"

public class FileFactory : JObject
{
public:

   FileFactory jinit_FileFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AbFile getInstance1(JString filePath)
   {
        return AbFile_createAbFileFromRawPath(filePath);
   }
   virtual AbFile getInstance2(AbFile file, JString childFilePath)
   {
        return AbFile_createAbFileWithChild(file, childFilePath);
   }
   virtual bool isFile(JString path)
   {
        AbFile file;
        file = AbFile_createAbFile(path);
        if (file.exists()) {
            return true;
        } else {
            return false;
        }
   }
};

FileFactory FileFactory_instance;

void FileFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileFactory_instance = (FileFactory { }).jinit_FileFactory_0();
}

FileFactory FileFactory_getInstance()
{
        return (FileFactory_jclinit(), FileFactory_instance);
}


