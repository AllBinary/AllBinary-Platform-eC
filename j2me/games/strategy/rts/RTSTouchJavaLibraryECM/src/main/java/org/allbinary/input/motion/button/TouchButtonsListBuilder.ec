/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
import "BasicArrayListD"
import "BasicArrayList"

public class TouchButtonsListBuilder : BaseTouchInput
{
public:
   BasicArrayList baseTouchInputList;

   void jfields_TouchButtonsListBuilder()
   {
    this.baseTouchInputList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   TouchButtonsListBuilder jinit_TouchButtonsListBuilder_0()
   {
      jinit_BaseTouchInput_0();
      jfields_TouchButtonsListBuilder();
      return this;
   }
   virtual void addList(BasicArrayList list)
   {
        int size;
        BaseTouchInput baseTouchInput;
        size = this.baseTouchInputList.size();
        baseTouchInput = null;
        { int index; for (index = 0; index < size; index++) {
            baseTouchInput = ((BaseTouchInput)(this.baseTouchInputList.get_(index)));
            list.addAllList(baseTouchInput.getList());
        } }
   }
   virtual void add(BaseTouchInput baseTouchInput)
   {
        this.baseTouchInputList.add(baseTouchInput);
   }
};


void TouchButtonsListBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


