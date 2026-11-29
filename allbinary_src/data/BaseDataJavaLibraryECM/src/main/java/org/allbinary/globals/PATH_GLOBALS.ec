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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"
import "AbPathData"
import "CommonStrings"

public class PATH_GLOBALS : JObject
{
public:
   JString DATA_PATH;
   JString INIT_PATH;
   JString VIEWS_PATH;
   JString LOG_PATH;
   JString BACKUP_PATH;
   PATH_GLOBALS jinit_PATH_GLOBALS_0()
   {
      CommonStrings jtemp1;
      jinit_JObject_0();
      {
        StringMaker stringBuffer;
        AbPathData abPathData;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        abPathData = AbPathData_getInstance();
        stringBuffer.append(JR_lit("data"));
        stringBuffer.append(abPathData.SEPARATOR);
        this.DATA_PATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        jtemp1 = CommonStrings_getInstance();
        stringBuffer.append(jtemp1.INIT);
        stringBuffer.append(abPathData.SEPARATOR);
        this.INIT_PATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        stringBuffer.append(JR_lit("log"));
        stringBuffer.append(abPathData.SEPARATOR);
        this.LOG_PATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.DATA_PATH);
        stringBuffer.append(JR_lit("backup"));
        stringBuffer.append(abPathData.SEPARATOR);
        this.BACKUP_PATH = stringBuffer.toString();
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append(this.INIT_PATH);
        stringBuffer.append(JR_lit("views"));
        stringBuffer.append(abPathData.SEPARATOR);
        this.VIEWS_PATH = stringBuffer.toString();
      }
      return this;
   }
};

PATH_GLOBALS PATH_GLOBALS_instance;

void PATH_GLOBALS_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PATH_GLOBALS_instance = (PATH_GLOBALS { }).jinit_PATH_GLOBALS_0();
}

PATH_GLOBALS PATH_GLOBALS_getInstance()
{
        return (PATH_GLOBALS_jclinit(), PATH_GLOBALS_instance);
}


