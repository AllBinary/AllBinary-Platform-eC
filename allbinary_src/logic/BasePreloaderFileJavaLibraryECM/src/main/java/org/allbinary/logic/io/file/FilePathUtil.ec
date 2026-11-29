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
import "AbPathData"
import "StringValidationUtil"
import "FilePathData"

//Used to correct user input for paths
public class FilePathUtil : JObject
{
public:
   FilePathUtil jinit_FilePathUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void FilePathUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString FilePathUtil_adjust(JString path)
{
        AbPathData abPathData;
        StringValidationUtil stringValidationUtil;
        FilePathData filePathData;
        abPathData = AbPathData_getInstance();
        stringValidationUtil = StringValidationUtil_getInstance();
        filePathData = FilePathData_getInstance();
        if (stringValidationUtil.isEmpty(path)) {
            return filePathData.PATH_START;
        }
        path = path.replaceChar(abPathData.SEPARATORCHAR, filePathData.SEPARATORCHAR);
        return path;
}


