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
// package org.allbinary.android.input.motion
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnalogControllerVisitor"
import "AnalogLocationInputFactory"
import "BasicArrayList"
import "AnalogLocationInput"
import "AllBinaryLayerManager"
import "AnalogLocationInputProcessor"

public class AllAnalogControllerVisitor : AnalogControllerVisitor
{
public:

   AllAnalogControllerVisitor jinit_AllAnalogControllerVisitor_0()
   {
      jinit_AnalogControllerVisitor_0();
      return this;
   }
   virtual void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInputProcessor analogLocationInputProcessor)
   {
      AnalogLocationInputFactory jtemp1;
        BasicArrayList analogLocationInputList;
        AnalogLocationInput analogLocationInput;
        jtemp1 = AnalogLocationInputFactory_getInstance();
        analogLocationInputList = jtemp1.getList();
        analogLocationInput = null;
        { int index; for (index = analogLocationInputList.size() - 1; index >= 0; index--) {
            analogLocationInput = ((AnalogLocationInput)(analogLocationInputList.get_(index)));
            analogLocationInputProcessor.process(allbinaryLayerManager, analogLocationInput);
        } }
   }
};


void AllAnalogControllerVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


