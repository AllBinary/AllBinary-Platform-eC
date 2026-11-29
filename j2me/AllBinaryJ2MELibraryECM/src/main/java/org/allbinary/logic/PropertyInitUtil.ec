/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "LogUtil"
import "StringMaker"

public class PropertyInitUtil : JObject
{
public:

   PropertyInitUtil jinit_PropertyInitUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

PropertyInitUtil PropertyInitUtil_instance;

void PropertyInitUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PropertyInitUtil_instance = (PropertyInitUtil { }).jinit_PropertyInitUtil_0();
}

PropertyInitUtil PropertyInitUtil_getInstance1(int value)
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        CommonStrings commonStrings;
        LogUtil logUtil;
        commonStrings = CommonStrings_getInstance();
        logUtil = LogUtil_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("PropertyInitUtil: "));
        jtemp1 = jtemp2.appendint(value);
        logUtil.putF(jtemp1.toString(), logUtil, commonStrings.CONSTRUCTOR);
        return (PropertyInitUtil_jclinit(), PropertyInitUtil_instance);
}


