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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "PersistentInputMapping"
import "MotionLaptopGameInputMapping"
import "CommonStrings"

public class PlatformInputMappingFactory : JObject
{
public:
   LogUtil logUtil;
   PersistentInputMapping inputToGameKeyMapping;

   void jfields_PlatformInputMappingFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.inputToGameKeyMapping = PersistentInputMapping_getNullInstance();
   }

   PlatformInputMappingFactory jinit_PlatformInputMappingFactory_0()
   {
      jinit_JObject_0();
      jfields_PlatformInputMappingFactory();
      return this;
   }
   virtual PersistentInputMapping getPersistentInputMappingInstance()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.inputToGameKeyMapping == PersistentInputMapping_getNullInstance()) {
                this.inputToGameKeyMapping = (MotionLaptopGameInputMapping { }).jinit_MotionLaptopGameInputMapping_0();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return this.inputToGameKeyMapping;
   }
};

PlatformInputMappingFactory PlatformInputMappingFactory_instance;

void PlatformInputMappingFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlatformInputMappingFactory_instance = (PlatformInputMappingFactory { }).jinit_PlatformInputMappingFactory_0();
}

PlatformInputMappingFactory PlatformInputMappingFactory_getInstance()
{
        return (PlatformInputMappingFactory_jclinit(), PlatformInputMappingFactory_instance);
}


