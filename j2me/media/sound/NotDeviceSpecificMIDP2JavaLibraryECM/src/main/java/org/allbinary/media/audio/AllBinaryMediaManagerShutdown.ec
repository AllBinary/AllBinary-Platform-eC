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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "AllBinaryMediaManager"
import "SoundsFactoryInterface"

public class AllBinaryMediaManagerShutdown : JObject
{
public:

   AllBinaryMediaManagerShutdown jinit_AllBinaryMediaManagerShutdown_0()
   {
      jinit_JObject_0();
      return this;
   }
};

AllBinaryMediaManagerShutdown AllBinaryMediaManagerShutdown_instance;

void AllBinaryMediaManagerShutdown_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryMediaManagerShutdown_instance = (AllBinaryMediaManagerShutdown { }).jinit_AllBinaryMediaManagerShutdown_0();
}

void AllBinaryMediaManagerShutdown_shutdown(JObject soundsFactoryInterface)
{
        LogUtil logUtil;
        CommonStrings commonStrings;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        logUtil.putF(commonStrings.START, (AllBinaryMediaManagerShutdown_jclinit(), AllBinaryMediaManagerShutdown_instance), JR_lit("shutdown"));
        AllBinaryMediaManager_shutdown(soundsFactoryInterface);
}


