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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TouchScreenTypesFactory"
import "TouchScreenType"
import "CommonStrings"
import "StringMaker"
import "StringUtil"

public class TouchScreenFactory : JObject
{
public:
   LogUtil logUtil;
   bool touch;
   bool multiTouch;
   bool multiTouchDistinct;
   TouchScreenType touchScreenType;

   void jfields_TouchScreenFactory()
   {
      TouchScreenTypesFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = TouchScreenTypesFactory_getInstance();
    this.touchScreenType = jtemp1.NOTOUCH;
   }
   TouchScreenFactory jinit_TouchScreenFactory_0()
   {
      jinit_JObject_0();
      jfields_TouchScreenFactory();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.setTouch(true);
            this.setMultiTouch(false);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, (TouchScreenFactory_jclinit(), TouchScreenFactory_SINGLETON), commonStrings.GET_INSTANCE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void setMultiTouch(bool multiTouch)
   {
        this.multiTouch = multiTouch;
   }
   virtual bool isMultiTouch()
   {
        return this.multiTouch;
   }
   virtual void setTouch(bool touch)
   {
        this.touch = touch;
   }
   virtual bool isTouch()
   {
        return this.touch;
   }
   virtual void setMultiTouchDistinct(bool multiTouchDistinct)
   {
        this.multiTouchDistinct = multiTouchDistinct;
   }
   virtual bool isMultiTouchDistinct()
   {
        return this.multiTouchDistinct;
   }
   virtual void setTouchScreenType(TouchScreenType touchScreenType)
   {
        this.touchScreenType = touchScreenType;
   }
   virtual TouchScreenType getTouchScreenType()
   {
        return this.touchScreenType;
   }
   virtual JString toString()
   {
      StringUtil jtemp2;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("TouchScreen: "));
        stringBuffer.appendboolean(this.isTouch());
        stringBuffer.append(JR_lit(" MultiTouch: "));
        stringBuffer.appendboolean(this.isMultiTouch());
        stringBuffer.append(JR_lit(" Distinct MultiTouch: "));
        stringBuffer.appendboolean(this.isMultiTouchDistinct());
        stringBuffer.append(JR_lit(" TouchScreenType: "));
        jtemp2 = StringUtil_getInstance();
        stringBuffer.append(jtemp2.toString1(this.getTouchScreenType()));
        return stringBuffer.toString();
   }
};

TouchScreenFactory TouchScreenFactory_SINGLETON;

void TouchScreenFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TouchScreenFactory_SINGLETON = (TouchScreenFactory { }).jinit_TouchScreenFactory_0();
}

TouchScreenFactory TouchScreenFactory_getInstance()
{
        return (TouchScreenFactory_jclinit(), TouchScreenFactory_SINGLETON);
}


