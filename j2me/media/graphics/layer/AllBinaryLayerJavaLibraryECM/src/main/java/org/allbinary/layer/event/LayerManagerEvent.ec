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
// package org.allbinary.layer.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "AllBinaryLayer"
import "LayerManager"
import "StringMaker"

public class LayerManagerEvent : AllBinaryEventObject
{
public:
   AllBinaryLayer layerInterface;
   JString crud;

   void jfields_LayerManagerEvent()
   {
    this.layerInterface = (AllBinaryLayer_jclinit(), AllBinaryLayer_NULL_ALLBINARY_LAYER);
   }
   LayerManagerEvent jinit_LayerManagerEvent_2(LayerManager layerManager, JString crud)
   {
      {
        jinit_AllBinaryEventObject_1(layerManager);
        jfields_LayerManagerEvent();
        this.crud = crud;
      }
      return this;
   }
   virtual AllBinaryLayer getLayerInterface()
   {
        return this.layerInterface;
   }
   virtual void setLayerInterface(AllBinaryLayer layerInterface)
   {
        this.layerInterface = layerInterface;
   }
   virtual JString toString()
   {
      AllBinaryLayer jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("LayerManagerEvent: \n"));
        stringBuffer.append(JR_lit("LayerInterface: "));
        jtemp1 = this.getLayerInterface();
        stringBuffer.append(jtemp1.toString());
        stringBuffer.append(JR_lit("\nCRUD: "));
        stringBuffer.append(this.crud);
        return stringBuffer.toString();
   }
};


void LayerManagerEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


