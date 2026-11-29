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
// package org.allbinary.logic.java
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FileExtensionData : JObject
{
public:
   JString DOT_JAVA_SOURCE;
   JString JAVA_SOURCE;

   void jfields_FileExtensionData()
   {
    this.DOT_JAVA_SOURCE = JR_lit(".java");
    this.JAVA_SOURCE = JR_lit("java");
   }
   FileExtensionData jinit_FileExtensionData_0()
   {
      jinit_JObject_0();
      jfields_FileExtensionData();
      {
      }
      return this;
   }
};

FileExtensionData FileExtensionData_instance;

void FileExtensionData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileExtensionData_instance = (FileExtensionData { }).jinit_FileExtensionData_0();
}

FileExtensionData FileExtensionData_getInstance()
{
        return (FileExtensionData_jclinit(), FileExtensionData_instance);
}


