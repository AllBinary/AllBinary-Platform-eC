/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "CommonSeps"

public class FileUnamedUtil : JObject
{
public:
   CommonSeps commonSeps;

   void jfields_FileUnamedUtil()
   {
    this.commonSeps = CommonSeps_getInstance();
   }

   FileUnamedUtil jinit_FileUnamedUtil_0()
   {
      jinit_JObject_0();
      jfields_FileUnamedUtil();
      return this;
   }
   virtual JString process(JString string)
   {
        JString simplifiedString;
        simplifiedString = string.toLowerCase();
        simplifiedString = simplifiedString.replace(this.commonSeps.SPACE, this.commonSeps.UNDERSCORE);
        simplifiedString = simplifiedString.replace(this.commonSeps.DASH, this.commonSeps.UNDERSCORE);
        return simplifiedString;
   }
};

FileUnamedUtil FileUnamedUtil_instance;

void FileUnamedUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileUnamedUtil_instance = (FileUnamedUtil { }).jinit_FileUnamedUtil_0();
}

FileUnamedUtil FileUnamedUtil_getInstance()
{
        return (FileUnamedUtil_jclinit(), FileUnamedUtil_instance);
}


