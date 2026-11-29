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
import "AnalogLocationInput"
import "AllBinaryLayerManager"
import "AnalogLocationInputProcessor"

public class SingleAnalogControllerVisitor : AnalogControllerVisitor
{
public:
   int playerInputId;
   SingleAnalogControllerVisitor jinit_SingleAnalogControllerVisitor_1(int playerInputId)
   {
      jinit_AnalogControllerVisitor_0();
      {
        this.playerInputId = playerInputId;
      }
      return this;
   }
   virtual void process(AllBinaryLayerManager allbinaryLayerManager, AnalogLocationInputProcessor analogLocationInputProcessor)
   {
      AnalogLocationInputFactory jtemp1;
        AnalogLocationInput analogLocationInput;
        jtemp1 = AnalogLocationInputFactory_getInstance();
        analogLocationInput = jtemp1.getInstanceForPlayer(this.playerInputId);
        analogLocationInputProcessor.process(allbinaryLayerManager, analogLocationInput);
   }
};


void SingleAnalogControllerVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


