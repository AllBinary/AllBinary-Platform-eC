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
// package org.allbinary.game.combat.destroy.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "NullGameCanvas"
import "AllBinaryGameCanvas"
import "AllBinaryLayer"
import "DestroyedEventHandler"
import "StringMaker"
import "StringUtil"

public class DestroyedEvent : AllBinaryEventObject
{
public:
   AllBinaryGameCanvas allBinaryGameCanvas;
   AllBinaryLayer allBinaryLayerInterface;

   void jfields_DestroyedEvent()
   {
    this.allBinaryGameCanvas = NullGameCanvas_getInstance();
    this.allBinaryLayerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
   }
   DestroyedEvent jinit_DestroyedEvent_1(AllBinaryGameCanvas combatGameCanvas)
   {
      {
        jinit_AllBinaryEventObject_1(DestroyedEventHandler_getInstance());
        jfields_DestroyedEvent();
        this.setAllBinaryGameCanvas(combatGameCanvas);
      }
      return this;
   }
   virtual AllBinaryGameCanvas getAllBinaryGameCanvas()
   {
        return this.allBinaryGameCanvas;
   }
   virtual AllBinaryLayer getLayerInterface()
   {
        return this.allBinaryLayerInterface;
   }
   void setAllBinaryGameCanvas(AllBinaryGameCanvas allBinaryGameCanvas)
   {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
   }
   virtual void setLayerInterfaceForCircularStaticPool(AllBinaryLayer allBinaryLayerInterface)
   {
        this.allBinaryLayerInterface = allBinaryLayerInterface;
   }
   virtual JString toString()
   {
      StringUtil jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("DestroyedEvent: \n"));
        stringBuffer.append(JR_lit("AllBinaryLayerInterface: "));
        stringBuffer.append(this.allBinaryLayerInterface.toString());
        stringBuffer.append(JR_lit("\nAllBinaryGameCanvas: "));
        jtemp1 = StringUtil_getInstance();
        stringBuffer.append(jtemp1.toString1(this.getAllBinaryGameCanvas()));
        return stringBuffer.toString();
   }
};


void DestroyedEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


