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
import "File"

public class FilePathData : JObject
{
public:
   uint16 SEPARATORCHAR;
   JString PATH_START;

   void jfields_FilePathData()
   {
    this.SEPARATORCHAR = ((uint16)'/');
    this.PATH_START = JR_lit("/");
   }
   FilePathData jinit_FilePathData_0()
   {
      jinit_JObject_0();
      jfields_FilePathData();
      {
        if (((uint16)'/') == ((uint16) '\\')) {
            this.PATH_START = JR_concat(JR_ofString(JR_lit("/")), JR_ofString(JR_lit("/")));
        }
      }
      return this;
   }
};

FilePathData FilePathData_instance;

void FilePathData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FilePathData_instance = (FilePathData { }).jinit_FilePathData_0();
}

FilePathData FilePathData_getInstance()
{
        return (FilePathData_jclinit(), FilePathData_instance);
}


