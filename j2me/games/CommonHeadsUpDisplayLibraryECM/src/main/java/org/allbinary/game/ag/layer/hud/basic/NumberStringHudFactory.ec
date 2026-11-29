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
// package org.allbinary.game.ag.layer.hud.basic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "NumberStringHud"
import "StringUtil"
import "BasicHudFactory"
import "BasicColorFactory"
import "LogUtil"
import "CommonStrings"

public class NumberStringHudFactory : JObject
{
public:
   NumberStringHud NULL_NUMBER_STRING_HUD;

   void jfields_NumberStringHudFactory()
   {
    this.NULL_NUMBER_STRING_HUD = this.createHud();
   }

   NumberStringHudFactory jinit_NumberStringHudFactory_0()
   {
      jinit_JObject_0();
      jfields_NumberStringHudFactory();
      return this;
   }
   virtual NumberStringHud createHud()
   {
      StringUtil jtemp1;
      BasicHudFactory jtemp2;
      BasicColorFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = StringUtil_getInstance();
            jtemp2 = BasicHudFactory_getInstance();
            jtemp3 = BasicColorFactory_getInstance();
            { NumberStringHud jreturnValue = (NumberStringHud { }).jinit_NumberStringHud_6(jtemp1.EMPTY_STRING, 9, jtemp2.ABSOLUTE, 1, 0, jtemp3.NULL_COLOR); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

JObject NumberStringHudFactory_instance;

void NumberStringHudFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NumberStringHudFactory_instance = NullUtil_getInstance();
}

NumberStringHudFactory NumberStringHudFactory_getInstance()
{
        if ((NumberStringHudFactory_jclinit(), NumberStringHudFactory_instance) == NullUtil_getInstance()) {
            NumberStringHudFactory_instance = (NumberStringHudFactory { }).jinit_NumberStringHudFactory_0();
        }
        return ((NumberStringHudFactory)((NumberStringHudFactory_jclinit(), NumberStringHudFactory_instance)));
}


