/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "NullPathFindingLayer"
import "PathFindingLayerInterface"
import "StringMaker"

public class RTSLayerEvent : AllBinaryEventObject
{
public:
   JObject rtsLayer;

   void jfields_RTSLayerEvent()
   {
    this.rtsLayer = (NullPathFindingLayer_jclinit(), NullPathFindingLayer_NULL_PATH_FINDING_LAYER);
   }
   RTSLayerEvent jinit_RTSLayerEvent_1(JObject rtsLayer)
   {
      {
        jinit_AllBinaryEventObject_1(rtsLayer);
        jfields_RTSLayerEvent();
      }
      return this;
   }
   virtual JString toString()
   {
      JObject jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("RTSLayerEvent: \n"));
        stringBuffer.append(JR_lit("RTSLayer: "));
        jtemp1 = this.getRtsLayer();
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(jtemp1, "toString"))(jtemp1)));
        return stringBuffer.toString();
   }
   virtual JObject getRtsLayer()
   {
        return this.rtsLayer;
   }
   virtual void setRtsLayer(JObject rtsLayer)
   {
        this.rtsLayer = rtsLayer;
   }
};


void RTSLayerEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


