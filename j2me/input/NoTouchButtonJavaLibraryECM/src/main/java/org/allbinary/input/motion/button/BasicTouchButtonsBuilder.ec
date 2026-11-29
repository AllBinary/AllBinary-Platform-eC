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
import "BaseTouchInput"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "BasicArrayListUtil"

public class BasicTouchButtonsBuilder : BaseTouchInput
{
public:
   LogUtil logUtil;

   void jfields_BasicTouchButtonsBuilder()
   {
    this.logUtil = LogUtil_getInstance();
   }

   BasicTouchButtonsBuilder jinit_BasicTouchButtonsBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_BasicTouchButtonsBuilder();
      return this;
   }
   virtual BasicArrayList getList()
   {
      BasicArrayListUtil jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.GET_LIST);
            list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            { BasicArrayList jreturnValue = list; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_LIST, e);
            jtemp1 = BasicArrayListUtil_getInstance();
            return jtemp1.getImmutableInstance();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BasicTouchButtonsBuilder BasicTouchButtonsBuilder_SINGLETON;

void BasicTouchButtonsBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicTouchButtonsBuilder_SINGLETON = (BasicTouchButtonsBuilder { }).jinit_BasicTouchButtonsBuilder_0();
}

BaseTouchInput BasicTouchButtonsBuilder_getInstance()
{
        return (BasicTouchButtonsBuilder_jclinit(), BasicTouchButtonsBuilder_SINGLETON);
}


