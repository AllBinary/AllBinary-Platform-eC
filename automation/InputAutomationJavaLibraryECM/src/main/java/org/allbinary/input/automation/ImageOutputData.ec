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
// package org.allbinary.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "FilePathData"

public class ImageOutputData : JObject
{
public:
   ImageOutputData jinit_ImageOutputData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString ImageOutputData_SAVE_PATH;

void ImageOutputData_jclinit()
{
   static bool jdone = false;
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      FilePathData jtemp6;
      FilePathData jtemp7;
   if (jdone) return;
   jdone = true;
   jtemp6 = FilePathData_getInstance();
    jtemp5 = (StringMaker { }).jinit_StringMaker_0();
    jtemp4 = jtemp5.append(JR_getProperty(JR_lit("user.dir")));
    jtemp7 = FilePathData_getInstance();
    jtemp3 = jtemp4.appendchar(jtemp6.SEPARATORCHAR);
    jtemp2 = jtemp3.append(JR_lit("saves"));
    jtemp1 = jtemp2.appendchar(jtemp7.SEPARATORCHAR);
    
   ImageOutputData_SAVE_PATH = jtemp1.toString();
}


