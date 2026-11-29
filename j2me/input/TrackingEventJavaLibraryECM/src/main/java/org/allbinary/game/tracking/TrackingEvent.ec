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
// package org.allbinary.game.tracking
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "AllBinaryLayer"
import "TrackingEventHandler"
import "StringMaker"

public class TrackingEvent : AllBinaryEventObject
{
public:
   AllBinaryLayer layerInterface;

   void jfields_TrackingEvent()
   {
    this.layerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
   }
   TrackingEvent jinit_TrackingEvent_1(JObject allBinaryLayerInterface)
   {
      {
        jinit_AllBinaryEventObject_1(allBinaryLayerInterface);
        jfields_TrackingEvent();
        if (allBinaryLayerInterface != TrackingEventHandler_getInstance()) {
            this.setLayerInterface(((AllBinaryLayer)(allBinaryLayerInterface)));
        }
      }
      return this;
   }
   virtual void init(JObject anyType)
   {
        this.setSource(anyType);
   }
   virtual AllBinaryLayer getLayerInterface()
   {
        return this.layerInterface;
   }
   void setLayerInterface(AllBinaryLayer layerInterface)
   {
        this.layerInterface = layerInterface;
   }
   virtual void setLayerInterfaceForCircularStaticPool(AllBinaryLayer layerInterface)
   {
        this.layerInterface = layerInterface;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("TrackingEvent: \n"));
        stringBuffer.append(JR_lit("LayerInterface: "));
        stringBuffer.append(this.layerInterface.toString());
        return stringBuffer.toString();
   }
};


void TrackingEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


