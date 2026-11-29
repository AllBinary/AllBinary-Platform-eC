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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "AllBinaryLayer"
import "CommonStrings"
import "AllBinaryLayerManager"

public class BasicLayerProcessor : JObject
{
public:
   LogUtil logUtil;
   BasicArrayList list;

   void jfields_BasicLayerProcessor()
   {
    this.logUtil = LogUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicLayerProcessor jinit_BasicLayerProcessor_0()
   {
      jinit_JObject_0();
      jfields_BasicLayerProcessor();
      {
      }
      return this;
   }
   virtual void add(AllBinaryLayer layerInterface)
   {
        if (!this.list.contains(layerInterface)) {
            this.list.add(layerInterface);
        }
   }
   virtual void process(AllBinaryLayerManager allBinaryLayerManager)
   {
      CommonStrings jtemp1;
        jtemp1 = CommonStrings_getInstance();
        JR_throw((Exception { }).jinit_Exception_1(jtemp1.NOT_IMPLEMENTED));
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

BasicLayerProcessor BasicLayerProcessor_NULL_LAYER_PROCESSOR;

void BasicLayerProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicLayerProcessor_NULL_LAYER_PROCESSOR = (BasicLayerProcessor { }).jinit_BasicLayerProcessor_0();
}


