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
import "NullUtil"
import "TouchButtonInput"
import "InputFactory"
import "BasicTouchInputFactory"

public class CancelTouchButtonInputFactory : JObject
{
public:
   TouchButtonInput * cancelInputArray;

   void jfields_CancelTouchButtonInputFactory()
   {
      InputFactory jtemp3;
    jtemp3 = InputFactory_getInstance();
    this.cancelInputArray = ((TouchButtonInput *) JR_newArray(sizeof(TouchButtonInput), jtemp3.MAX));
   }
   CancelTouchButtonInputFactory jinit_CancelTouchButtonInputFactory_0()
   {
      jinit_JObject_0();
      jfields_CancelTouchButtonInputFactory();
      {
        BasicTouchInputFactory basicTouchInputFactory;
        basicTouchInputFactory = BasicTouchInputFactory_getInstance();
        { int index; for (index = JR_len(this.cancelInputArray) - 1; index >= 0; index--) {
            this.cancelInputArray[JR_index((void *)(this.cancelInputArray), index)] = basicTouchInputFactory.NONE;
        } }
        this.cancelInputArray[JR_index((void *)(this.cancelInputArray), basicTouchInputFactory.UP.getSourceId())] = basicTouchInputFactory.DOWN;
        this.cancelInputArray[JR_index((void *)(this.cancelInputArray), basicTouchInputFactory.DOWN.getSourceId())] = basicTouchInputFactory.UP;
        this.cancelInputArray[JR_index((void *)(this.cancelInputArray), basicTouchInputFactory.LEFT.getSourceId())] = basicTouchInputFactory.RIGHT;
        this.cancelInputArray[JR_index((void *)(this.cancelInputArray), basicTouchInputFactory.RIGHT.getSourceId())] = basicTouchInputFactory.LEFT;
      }
      return this;
   }
   virtual TouchButtonInput getCancel(TouchButtonInput touchButtonInput)
   {
        return this.cancelInputArray[JR_index((void *)(this.cancelInputArray), touchButtonInput.getSourceId())];
   }
};

JObject CancelTouchButtonInputFactory_instance;

void CancelTouchButtonInputFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   CancelTouchButtonInputFactory_instance = jtemp1.NULL_OBJECT;
}

CancelTouchButtonInputFactory CancelTouchButtonInputFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((CancelTouchButtonInputFactory_jclinit(), CancelTouchButtonInputFactory_instance) == jtemp2.NULL_OBJECT) {
            CancelTouchButtonInputFactory_instance = (CancelTouchButtonInputFactory { }).jinit_CancelTouchButtonInputFactory_0();
        }
        return ((CancelTouchButtonInputFactory)((CancelTouchButtonInputFactory_jclinit(), CancelTouchButtonInputFactory_instance)));
}


