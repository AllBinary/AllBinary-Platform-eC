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
// package org.allbinary.logic.io.path
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPath"
import "StringUtil"
import "AbPathData"
import "PathUtil"

public class AbFilePath : AbPath
{
public:
   AbFilePath jinit_AbFilePath_1(JString aPath)
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      AbPath jtemp3;
      {
        AbPathData pathData;
        PathUtil abPathUtil;
        jtemp1 = StringUtil_getInstance();
        jtemp2 = StringUtil_getInstance();
        jinit_AbPath_2(jtemp1.EMPTY_STRING, jtemp2.EMPTY_STRING);
        pathData = AbPathData_getInstance();
        abPathUtil = PathUtil_getInstance();
        this.schema = this.getSchema(aPath);
        this.setName(pathData.getNameFromPath(aPath));
        jtemp3 = abPathUtil.removeNameFromPath(aPath);
        this.setPath(abPathUtil.adjust(this.getPathFromPath(jtemp3.toString())));
      }
      return this;
   }
};


void AbFilePath_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


